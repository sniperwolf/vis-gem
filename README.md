# vis-gem

[![Gem version](https://img.shields.io/gem/v/vis-gem.svg)](https://rubygems.org/gems/vis-gem)
[![CI](https://github.com/sniperwolf/vis-gem/actions/workflows/ci.yml/badge.svg)](https://github.com/sniperwolf/vis-gem/actions/workflows/ci.yml)

This Rails engine packages **vis.js 4.21.0** for existing applications using
Sprockets. The [original vis.js repository](https://github.com/visjs/vis) is
archived. This gem receives limited maintenance for asset integration.
For new projects, use the [current vis.js packages](#migrating-to-current-visjs-packages).

## Installation with Sprockets

To install the fix directly from the signed GitHub release, add this line
to your Gemfile and run `bundle install`.

```ruby
gem "vis-gem", git: "https://github.com/sniperwolf/vis-gem.git", tag: "4.21.0.1"
```

If [RubyGems](https://rubygems.org/gems/vis-gem/versions) lists 4.21.0.1
or a newer patch, you can use the registry instead.

```ruby
gem "vis-gem", "~> 4.21.0.1"
```

Include the JavaScript in `app/assets/javascripts/application.js`.

```js
//= require vis
```

Include the stylesheet in the leading comment of
`app/assets/stylesheets/application.css`. If you already import `vis` in
your stylesheet, include it only once.

```css
/*
 *= require vis
 */
```

Make sure your Sprockets manifest links the application's JavaScript and
stylesheet bundles. Sprockets expands the directives and exposes the
`vis` global, including `vis.Network` and `vis.Timeline`.

### Upgrading from 4.21.0.0

Run `bundle update vis-gem` and rebuild your production assets. Version
4.21.0.1 corrects the paths to the navigation and manipulation icons.
With Sprockets 4 and the default `sprockets-rails` CSS URL processor enabled
(`config.assets.resolve_assets_in_css_urls = true`), the pipeline links the
icons and fingerprints their URLs. You can remove the old `network/*`
precompile entry if you added it only for this gem.

To verify the fix, precompile with `RAILS_ENV=production bin/rails assets:precompile`
and load a graph with `interaction: { navigationButtons: true }`. The navigation
controls should display icons from the configured asset prefix, such as
`/assets/network/plus-<digest>.png`.

## Migrating to current vis.js packages

[Rails 8 defaults to Propshaft](https://guides.rubyonrails.org/asset_pipeline.html).
The Sprockets directives above require a Sprockets application. If you are
moving to Propshaft or modernizing your frontend, migrate one visualization
at a time.

1. Choose [vis-network](https://github.com/visjs/vis-network) for graphs,
   [vis-timeline](https://github.com/visjs/vis-timeline) for Timeline and Graph2d,
   [vis-graph3d](https://github.com/visjs/vis-graph3d) for 3D plots, or
   [vis-data](https://github.com/visjs/vis-data) for shared data collections.
2. Install the packages you use through your
   [JavaScript build](https://guides.rubyonrails.org/working_with_javascript_in_rails.html).
   For example, run `npm install vis-network vis-timeline` for both widgets.
   With a bundler that handles CSS imports, use the standalone entry points.

   ```js
   import { Network } from "vis-network/standalone"
   import { Timeline } from "vis-timeline/standalone"
   import "vis-timeline/styles/vis-timeline-graph2d.min.css"

   const graph = new Network(graphElement, graphData, graphOptions)
   const timeline = new Timeline(timelineElement, items, timelineOptions)
   ```

3. Replace the old global constructors, review changed options and events,
   and verify your data, styles and interactions against each package's docs.
   Remove the legacy JavaScript, CSS and gem once all views have migrated.

## Changelog

- **4.21.0.1** fixes [missing Network icons](https://github.com/sniperwolf/vis-gem/issues/2)
  in `vis.css`, `vis.min.css` and `vis-network.min.css`. The JavaScript remains
  at 4.21.0.
- **4.21.0.0** packages vis.js 4.21.0.
- **4.20.1.0** packages vis.js 4.20.1.
- **4.20.0** first release with vis.js 4.20.0.

See [Contributing](CONTRIBUTING.md) for the test setup. Thanks to
[luciuschoi](https://github.com/luciuschoi/visjs-rails/) for the original idea.

## License

The Rails wrapper is released under the [MIT license](LICENSE.md).
The bundled vis.js code retains its upstream MIT and Apache 2.0 notices.
