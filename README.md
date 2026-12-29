<h1 align="center">
  <a href="https://rubygems.org/gems/vis-gem">
    <img src=".github/vis-gem.png" alt="vis-gem — View the Rails integration for vis.js on RubyGems" width="100%">
  </a>
</h1>

<div align="center">

[![Gem version](https://img.shields.io/gem/v/vis-gem.svg)](https://rubygems.org/gems/vis-gem)
[![CI](https://github.com/sniperwolf/vis-gem/actions/workflows/ci.yml/badge.svg)](https://github.com/sniperwolf/vis-gem/actions/workflows/ci.yml)

</div>

This Rails engine packages **vis.js 4.21.0** for existing applications using
Sprockets. The [original vis.js repository](https://github.com/visjs/vis) is
archived. This gem receives limited maintenance for asset integration.
For new projects, use the [current vis.js packages](#migrating-to-current-visjs-packages).

## Installation with Sprockets

Add [vis-gem from RubyGems](https://rubygems.org/gems/vis-gem/versions/4.21.0.1)
to your application's Gemfile and run `bundle install`.

```ruby
gem "vis-gem", "~> 4.21.0.1"
```

This allows patch releases in the 4.21.0 series starting with 4.21.0.1.
The [signed GitHub release](https://github.com/sniperwolf/vis-gem/releases/tag/4.21.0.1)
also includes the same `.gem` file.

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

Version 4.21.0.1 fixes the [missing navigation and manipulation icons](https://github.com/sniperwolf/vis-gem/issues/2)
without changing the bundled JavaScript.

1. If your Gemfile pins 4.21.0.0 or uses a Git source, replace that entry
   with the RubyGems line above and run `bundle install`. If your existing
   constraint already allows 4.21.0.1, run `bundle update vis-gem`.
2. Check the resolved version with `bundle info vis-gem` and commit the
   updated `Gemfile.lock` with your application.
3. Rebuild your assets with `RAILS_ENV=production bin/rails assets:precompile`
   and open a graph with `interaction: { navigationButtons: true }`.
   Check that the navigation icons load and that the zoom buttons work.

With Sprockets 4 and the default `sprockets-rails` CSS URL processor enabled
(`config.assets.resolve_assets_in_css_urls = true`), the pipeline links the
icons and fingerprints their URLs, for example `/assets/network/plus-<digest>.png`.
You can remove the old `network/*` precompile entry if you added it only for
this gem. If requests still go to `img/network/`, check whether your app
serves an older copy of the stylesheet.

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

- **[4.21.0.1](https://rubygems.org/gems/vis-gem/versions/4.21.0.1)** fixes [missing Network icons](https://github.com/sniperwolf/vis-gem/issues/2)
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
