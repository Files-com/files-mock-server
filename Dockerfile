# The official Ruby 4.0.10 images on Debian 12 (bookworm), each pinned by its multi-platform index digest so the base
# cannot change under a build. Only linux/amd64 builds have been checked (see README).
#
# The build stage has the compilers that the native gems and the json fix need. The image is the slim stage, which
# takes from it only the installed gems and the compiled json fix.
FROM ruby:4.0.10-bookworm@sha256:12e5e38907dd5554d915fcb7aae188e622b27214988fe6a7d0046056cc80bfc5 AS build

WORKDIR /files-mock-server
COPY . .
# Applies the security fixes the pinned base does not have yet, which image-updates.sh pins by version and SHA-256:
# json 2.19.9 in place of Ruby's default json 2.18.3 for Ruby run outside the bundle. When vendor/cache exists, the
# fixes come only from there and must match those hashes; otherwise from rubygems.org and, for any pinned Debian
# package, Debian's signed archive.
RUN if [ -d vendor/cache ]; then sh image-updates.sh install vendor/cache; else sh image-updates.sh install; fi
# Installs exactly what Gemfile.lock names with the Bundler it names under BUNDLED WITH (keep the two versions in
# step), on the base image's own RubyGems, except the development and test groups. Frozen, a Gemfile that disagrees
# with Gemfile.lock fails the build instead of changing the lock. When vendor/cache exists, Bundler is installed from
# its cached archive and bundle install uses cached gems or gems already installed in the base. A dependency missing
# from both fails without a fetch.
ENV BUNDLE_FROZEN=true BUNDLE_WITHOUT=development:test
RUN if [ -d vendor/cache ]; then \
      gem install --local --no-document vendor/cache/bundler-4.0.21.gem && bundle install --local; \
    else \
      gem install --no-document bundler --version 4.0.21 && bundle install; \
    fi

FROM ruby:4.0.10-slim-bookworm@sha256:5ac6b9f959a3356af5fc4f6a80a30106d99fd51785633f8a365be73cbe84e199
LABEL maintainer="Action Verb, LLC <https://github.com/Files-com>"

WORKDIR /files-mock-server
COPY . .
# The json fix the build stage compiled. image-updates.sh finds it installed, removes this stage's own default json and
# applies any pinned Debian package to this stage's packages.
COPY --from=build /usr/local/lib/ruby/gems/4.0.0 /usr/local/lib/ruby/gems/4.0.0
RUN if [ -d vendor/cache ]; then sh image-updates.sh install vendor/cache; else sh image-updates.sh install; fi
COPY --from=build /usr/local/bundle /usr/local/bundle
ENV BUNDLE_FROZEN=true BUNDLE_WITHOUT=development:test
# Runs the server as an unprivileged user, which owns only its home directory and cannot write to the installed gems
# or Bundler's settings.
RUN chmod 0755 /usr/local/bundle \
    && groupadd --gid 10001 files-mock-server \
    && useradd --no-log-init --uid 10001 --gid files-mock-server --create-home --home-dir /home/files-mock-server \
      --shell /usr/sbin/nologin files-mock-server
USER 10001:10001

EXPOSE 4041
ENTRYPOINT ["bundle", "exec", "puma"]
