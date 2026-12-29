# frozen_string_literal: true

ENV["RAILS_ENV"] = "production"

require "tmpdir"
require "rubygems/package"
require "action_controller/railtie"
require "sprockets/railtie"
require "rake"
require "minitest/autorun"

class AssetTestApp < Rails::Application
end

class AssetsTest < Minitest::Test
  PACKAGE = File.expand_path(ARGV.shift)
  ICONS = %w[addNodeIcon backIcon connectIcon cross deleteIcon downArrow editIcon
             leftArrow minus plus rightArrow upArrow zoomExtends].freeze

  def test_packaged_assets
    Dir.mktmpdir("vis-gem") do |dir|
      gem_root = Pathname.new(dir).join("gem")
      Gem::Package.new(PACKAGE).extract_files(gem_root.to_s)
      $LOAD_PATH.unshift(gem_root.join("lib").to_s)
      require "vis/gem"
      assert_equal gem_root.realpath, Vis::Gem::Engine.root.realpath

      root = Pathname.new(dir).join("app")
      %w[config javascripts stylesheets].each { |path| root.join("app/assets", path).mkpath }
      root.join("app/assets/javascripts/application.js").write("//= require vis\n")
      root.join("app/assets/stylesheets/application.css").write("/*\n *= require vis\n */\n")
      root.join("app/assets/config/manifest.js").write(<<~JS)
        //= link application.js
        //= link application.css
        //= link vis.min.css
        //= link vis-network.min.css
        //= link vis-timeline-graph2d.min.css
        //= link vis-network.min.js
        //= link vis-timeline-graph2d.min.js
      JS

      config = AssetTestApp.config
      config.root = root
      config.eager_load = false
      config.secret_key_base = SecureRandom.hex(64)
      config.assets.compile = false
      config.assets.digest = true
      config.assets.prefix = "/static"
      AssetTestApp.initialize!
      AssetTestApp.load_tasks
      Rake::Task["assets:precompile"].invoke

      output = root.join("public/static")
      manifest = Sprockets::Manifest.new(output.to_s).assets
      %w[application.js vis-network.min.js vis-timeline-graph2d.min.js vis-timeline-graph2d.min.css].each do |name|
        assert output.join(manifest.fetch(name)).size.positive?, name
      end
      expected = ICONS.map do |icon|
        logical = "network/#{icon}.png"
        digest = manifest.fetch(logical)
        refute_equal logical, digest
        assert_equal gem_root.join("vendor/assets/images", logical).binread, output.join(digest).binread
        "/static/#{digest}"
      end
      %w[application.css vis.min.css vis-network.min.css].each do |name|
        css = output.join(manifest.fetch(name)).read
        urls = css.scan(/url\(["']?([^"')]+\.png)["']?\)/).flatten
        assert_equal expected.sort, urls.sort, name
      end
    end
  end
end
