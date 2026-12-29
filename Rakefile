require "bundler/gem_tasks"
require "tmpdir"

desc "Build the gem and precompile its assets in a temporary Rails application"
task :test do
  Dir.mktmpdir("vis-gem-package") do |dir|
    package = File.join(dir, "vis-gem.gem")
    ruby "-S", "gem", "build", "vis-gem.gemspec", "--output", package
    ruby "test/assets_test.rb", package
  end
end

task default: :test
