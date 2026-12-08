source 'https://rubygems.org'

gem 'activesupport', '~> 8.1', '>= 8.1.4.1'
gem 'grape', '~> 3.1.1'
gem 'puma', '~> 8.0', '>= 8.0.2'
gem 'rack', '~> 3.2', '>= 3.2.9'

# Tools for working on the server, which the Docker image does not install.
group :development do
  gem 'puma-daemon', '~> 0.5', require: false
  # Exact: setup.sh, build.sh and lint.sh format and check the generated code with this version.
  gem 'rubocop', '= 1.91.0'
end

group :test do
  # Explicit because the minitest locked through activesupport alone needs mutex_m, which Ruby 3.4 no longer ships by default.
  gem 'minitest', '~> 5.27'
end
