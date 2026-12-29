require_relative "lib/vis/gem/version"

Gem::Specification.new do |spec|
  spec.name          = "vis-gem"
  spec.version       = Vis::Gem::VERSION
  spec.authors       = ["Fabrizio Fallico"]
  spec.email         = ["me@fabriziofallico.com"]
  spec.summary       = "Legacy vis.js 4.21.0 assets for the Rails Sprockets pipeline"
  spec.description   = "A Rails engine providing the original vis.js JavaScript, stylesheets and Network icons for existing Sprockets applications."
  spec.homepage      = "https://github.com/sniperwolf/vis-gem"
  spec.license       = "MIT"
  spec.metadata      = {
    "allowed_push_host" => "https://rubygems.org",
    "source_code_uri"   => spec.homepage,
    "bug_tracker_uri"   => "#{spec.homepage}/issues",
    "changelog_uri"     => "#{spec.homepage}#changelog"
  }

  spec.files = Dir["lib/**/*.rb", "vendor/assets/**/*.{js,css,png}", "README.md", "LICENSE.md", "CONTRIBUTING.md"]
  spec.require_paths = ["lib"]
end
