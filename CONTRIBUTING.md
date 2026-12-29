# Contributing to vis-gem

Keep changes focused on packaging the original vis.js assets for Sprockets.
Please include your Ruby, Rails, Sprockets and sprockets-rails versions in
asset-related bug reports, along with a minimal example.

## Running the tests

Use Ruby 3.3 or newer with Bundler. Run the following in a checkout.

```sh
bundle install
bundle exec rake test
```

The test builds and extracts the gem, boots a temporary Rails application
and runs `assets:precompile` in production mode. It checks the bundled and
minified stylesheets against the fingerprinted PNG files in the manifest.

The default test application uses Rails 8.1 with Sprockets. To test Rails 7.2,
run both commands with the same version constraint.

```sh
RAILTIES_VERSION='~> 7.2.0' bundle install
RAILTIES_VERSION='~> 7.2.0' bundle exec rake test
```

Open a pull request describing the issue and the results of your tests.
