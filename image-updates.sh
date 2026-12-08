#!/bin/sh
# Security fixes the Docker image applies on top of its pinned base image, each pinned by version and SHA-256
# (see README, "Docker Image Usage"):
# - json 2.19.9 (CVE-2026-54696), which replaces Ruby 4.0.10's default json 2.18.3 for Ruby run outside the bundle.
#   The server keeps the json version its Gemfile.lock names.
# The 4.0.10 slim base already has Debian 12's OpenSSL 3.0.22-1~deb12u2, so no Debian package is pinned. A Debian fix
# goes in UPDATES as its amd64 .deb from Debian's security archive.
#
#   sh image-updates.sh fetch DIRECTORY      downloads each file below into DIRECTORY and checks its SHA-256
#   sh image-updates.sh install [DIRECTORY]  in each stage of the image build: installs the files in DIRECTORY, which
#                                            must have the SHA-256 below, or, without one, the same versions of any
#                                            Debian packages from Debian's archive and the json archive from
#                                            rubygems.org, checked against its SHA-256 before it is installed. A json
#                                            already installed is kept.
set -eu

# SHA-256, file name and HTTPS source of each update. Debian files are the amd64 builds; installing without a
# DIRECTORY takes the same versions for the image's own architecture, authenticated by Debian's signed archive.
UPDATES='9b9025b7cdddafa38d316eca0b2358488e42d417045c1b90d216a9fefe46b79a json-2.19.9.gem https://rubygems.org/downloads/json-2.19.9.gem'
JSON_VERSION=2.19.9
DEFAULT_JSON=2.18.3

fail() {
  echo "image-updates.sh: $*" >&2
  exit 1
}

sha256() {
  if command -v sha256sum > /dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d ' ' -f 1
}

# Every file must be in DIRECTORY with its SHA-256.
check() {
  while read -r sum file url; do
    [ -f "$1/$file" ] || fail "$1/$file is missing"
    [ "$(sha256 "$1/$file")" = "$sum" ] || fail "$1/$file does not have SHA-256 $sum"
  done <<EOF
$UPDATES
EOF
}

# The SHA-256 of one file.
sum_of() {
  while read -r sum file url; do [ "$file" != "$1" ] || echo "$sum"; done <<EOF
$UPDATES
EOF
}

# The HTTPS source of one file.
url_of() {
  while read -r sum file url; do [ "$file" != "$1" ] || echo "$url"; done <<EOF
$UPDATES
EOF
}

# The Debian package files in a DIRECTORY.
debs() {
  while read -r sum file url; do
    case "$file" in *.deb) echo "$1/$file" ;; esac
  done <<EOF
$UPDATES
EOF
}

# name=version of each Debian package, from its file name.
packages() {
  while read -r sum file url; do
    case "$file" in *.deb) rest=${file#*_}; echo "${file%%_*}=${rest%%_*}" ;; esac
  done <<EOF
$UPDATES
EOF
}

fetch() {
  mkdir -p "$1"
  while read -r sum file url; do
    curl --fail --silent --show-error --location --proto '=https' --output "$1/$file" "$url"
  done <<EOF
$UPDATES
EOF
  check "$1"
}

# Whether json is already installed in the gem directory $1, as the image's slim stage receives it from the build stage,
# which has the compilers its native extensions need.
json_installed() {
  [ -f "$1/specifications/json-$JSON_VERSION.gemspec" ]
}

install() {
  gem_dir=$(ruby -e 'print Gem.default_dir')
  if [ -n "${1:-}" ]; then
    check "$1"
    deb_files=$(debs "$1")
    # shellcheck disable=SC2086 # one word per file: the names and vendor/cache have no spaces
    [ -z "$deb_files" ] || DEBIAN_FRONTEND=noninteractive dpkg -i $deb_files
    json_installed "$gem_dir" || gem install --local --no-document --install-dir "$gem_dir" "$1/json-$JSON_VERSION.gem"
  else
    if [ -n "$(packages)" ]; then
      sed -i 's|http://deb.debian.org|https://deb.debian.org|g' /etc/apt/sources.list.d/debian.sources
      apt-get update
      # shellcheck disable=SC2046 # one word per name=version
      DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends $(packages)
      rm -rf /var/lib/apt/lists/*
    fi
    if ! json_installed "$gem_dir"; then
      # The json archive must match its pin before RubyGems runs any of it, such as its native extension builds.
      download=$(mktemp -d)
      curl --fail --silent --show-error --location --proto '=https' --output "$download/json-$JSON_VERSION.gem" "$(url_of "json-$JSON_VERSION.gem")"
      [ "$(sha256 "$download/json-$JSON_VERSION.gem")" = "$(sum_of "json-$JSON_VERSION.gem")" ] \
        || fail "rubygems.org served json-$JSON_VERSION.gem with another SHA-256"
      gem install --local --no-document --install-dir "$gem_dir" "$download/json-$JSON_VERSION.gem"
      rm -r "$download"
    fi
  fi
  for package in $(packages); do
    [ "$(dpkg-query -W -f='${Version}' "${package%%=*}")" = "${package#*=}" ] || fail "${package%%=*} is not ${package#*=}"
  done
  # Removes the default json: its files, native extensions, specification and empty gem directory (rmdir fails if it
  # holds anything), so no Ruby in the image can load it, even with --disable-gems.
  ruby -rfileutils -e '
    stubs = Gem::Specification.default_stubs.select { |stub| stub.name == "json" }
    abort "image-updates.sh: the default json is #{stubs.map(&:version).join(", ")}, not #{ARGV[0]}" unless stubs.map { |stub| stub.version.to_s } == [ ARGV[0] ]
    stub = stubs.first
    lib, arch = RbConfig::CONFIG.values_at("rubylibdir", "rubyarchdir")
    FileUtils.rm_r([ File.join(lib, "json.rb"), File.join(lib, "json"), File.join(arch, "json"), stub.loaded_from ])
    FileUtils.rm_rf(File.join(Gem.default_dir, "extensions", Gem::Platform.local.to_s, Gem.extension_api_version, "json-#{ARGV[0]}"))
    Dir.rmdir(stub.full_gem_path) if File.directory?(stub.full_gem_path)' "$DEFAULT_JSON"
  [ "$(ruby -e 'require "json"; print JSON::VERSION')" = "$JSON_VERSION" ] || fail "Ruby does not load json $JSON_VERSION"
  if ruby --disable-gems -e 'require "json"' 2> /dev/null; then fail "Ruby can still load a json outside the installed gems"; fi
}

case "${1:-}" in
  fetch) [ $# -eq 2 ] || fail "usage: sh image-updates.sh fetch DIRECTORY"; fetch "$2" ;;
  install) [ $# -le 2 ] || fail "usage: sh image-updates.sh install [DIRECTORY]"; install "${2:-}" ;;
  *) fail "usage: sh image-updates.sh fetch DIRECTORY | install [DIRECTORY]" ;;
esac
