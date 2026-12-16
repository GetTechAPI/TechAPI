# Versioning and stability

TechAPI is a dataset. This page says what you can rely on when you build on it.

## Releases

- A release is a merge of `develop` into `main`. The public API is rebuilt from `main`.
- Each release is tagged `data-YYYY.MM.DD` (a second release on the same day is
  `data-YYYY.MM.DD.2`) and has notes under
  [Releases](https://github.com/GetTechAPI/TechAPI/releases) with these sections:
  Additions, Removals, Corrections and Statistics.
- Releases happen when there is something to publish, about every two weeks.

## What stays

- **URL shapes.** `v1/index.json`, `v1/<collection>/index.json` and
  `v1/<collection>/<slug>/index.json` keep working for as long as `v1` exists.
- **Slugs.** A slug is never reused for a different product.
- **Field meaning.** A field keeps its name, type and unit within `v1`.
- **Sources.** Every record cites at least one source in `source_urls`.

## What can change in any release

- New records, new collections and new fields.
- Values: a spec is corrected when a source shows it was wrong. `null` means no
  source states the value; it can be filled later.
- `verified` can go from `false` to `true`, and back when a later check finds
  the cited source no longer supports the record.
- A record can be removed when it turns out to be a duplicate, not a real
  product, or its owner asks. Every removed or renamed slug is listed under
  **Removals** in the notes of the release that drops it, with the slug that
  replaces it when there is one.

## What needs a new major version

Removing a field, renaming it, or changing its type, unit or meaning. That
would be published as `v2` next to `v1`, and announced in the release notes
before `v1` is retired.

## Pinning a release

The API on GitHub Pages always serves the latest release. To read the data as
it was at one release, use the tag:

```text
https://cdn.jsdelivr.net/gh/GetTechAPI/TechAPI@data-2026.12.11/data/socket/lga1700.json
https://raw.githubusercontent.com/GetTechAPI/TechAPI/data-2026.12.11/data/socket/lga1700.json
```

These serve the source files under `data/`, whose layout is described in the
[README](README.md#data). They hold the same fields as the API, without the
computed `score`, `id`, `url`, `created_at` and `updated_at`, and a reference
to another record (a CPU's `manufacturer`) is that record's slug, not an object.
