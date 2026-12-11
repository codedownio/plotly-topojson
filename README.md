# @codedown/plotly-topojson

The topojson files that [plotly.js](https://github.com/plotly/plotly.js) uses to draw `geo` subplots (`scattergeo`, `choropleth`), packaged so they can be served alongside an application instead of fetched from `cdn.plot.ly`.

The plotly.js npm package doesn't ship these files, and by default plotly.js fetches them from `https://cdn.plot.ly/un/`. This package contains the same 18 files, copied unmodified from the plotly.js repository. The package version matches the plotly.js version they come from.

## Usage

Serve the `topojson/` directory from your app, and point plotly.js at it:

```js
Plotly.newPlot(div, data, layout, { topojsonURL: "/plotly-topojson/" });
```

The directory holds `<scope>_<resolution>m.json` for each scope (`world`, `usa`, `europe`, `asia`, `africa`, `north-america`, `south-america`, `oceania`, `antarctica`) at resolutions 110 and 50. plotly.js only fetches the one a chart needs; the default world map is `world_110m.json` (285 KB, about 110 KB gzipped).

## Updating

```sh
./scripts/update.sh <plotly.js version>
```

This replaces `topojson/` and `LICENSE` with the files from that plotly.js tag and sets the package version to match.

## License

MIT, as plotly.js. See `LICENSE` and `NOTICE.md` for the data sources.
