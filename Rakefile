require "bundler/gem_tasks"
require_relative "lib/vis/gem/version"

desc "Build the gem and precompile its assets in a temporary Rails application"
task test: :build do
  ruby "test/assets_test.rb", "pkg/vis-gem-#{Vis::Gem::VERSION}.gem"
end

task default: :test
