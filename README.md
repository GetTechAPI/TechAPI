<p align="center">
  <img src="site/public/techapi-mark.png" alt="TechAPI" width="120">
</p>

<h1 align="center">TechAPI</h1>

<p align="center">
  <strong>Open, source-cited specs for PC parts: CPUs, GPUs, chipsets, sockets and standards.</strong><br>
  Plus phones, tablets, laptops and more. Free, share-alike, static JSON.
</p>

<p align="center">
  <a href="https://github.com/GetTechAPI/TechAPI/actions/workflows/pages.yml"><img src="https://github.com/GetTechAPI/TechAPI/actions/workflows/pages.yml/badge.svg" alt="pages"></a>
  <a href="https://github.com/GetTechAPI/TechAPI/releases/latest"><img src="https://img.shields.io/github/v/release/GetTechAPI/TechAPI?label=data" alt="latest data release"></a>
  &nbsp;Data: <strong>CC-BY-SA 4.0</strong>
</p>

**PC parts:** 6,437 processors (95% verified), 2,864 graphics chips, 726 chipsets, 86 sockets, 141 standards.<br>
**All:** 227,291 records in 16 collections, **105,227 checked against the source they cite** · [latest release](https://github.com/GetTechAPI/TechAPI/releases/latest) ·
[site and playground](https://gettechapi.github.io/TechAPI/) · [API reference](https://gettechapi.github.io/TechAPI/docs/)

## Quick start

No key and no sign-up. The API is static JSON on GitHub Pages:

```bash
curl https://gettechapi.github.io/TechAPI/v1/cpus/core-i9-14900k/index.json
```

```json
{
  "slug": "core-i9-14900k",
  "name": "Intel Core i9-14900K",
  "release_date": "2023-10-17",
  "socket_slug": "lga1700",
  "cores": 24,
  "threads": 32,
  "tdp_w": 125,
  "msrp_usd": 589,
  "verified": true,
  "source_urls": ["https://en.wikipedia.org/wiki/List_of_Intel_processors#Raptor_Lake_Refresh", "…"]
}
```

```js
const cpu = await fetch("https://gettechapi.github.io/TechAPI/v1/cpus/core-i9-14900k/index.json").then((r) => r.json());
```

The response above is shortened. A few URL shapes cover everything:

| URL | Returns |
| --- | --- |
| `https://gettechapi.github.io/TechAPI/v1/index.json` | Every collection with its record count, and the data release |
| `…/v1/<collection>/index.json` | Every record of a collection: `slug`, `name` and `url` |
| `…/v1/<collection>/<slug>/index.json` | One record |
| `…/v1/<collection>/search.json` | One compact row per record, for searching and filtering |
| `…/v1/<collection>/all.json` | Every full record of the collection |
| `…/v1/recent.json` | The 100 most recently changed records |

Every `url` inside a response is a full address you can fetch as it is.

Requests from a browser work: GitHub Pages sends `Access-Control-Allow-Origin: *`.

## Collections

| Collection | What it holds | Records | Products | Verified |
| --- | --- | ---: | ---: | ---: |
| [`/v1/cpus`](https://gettechapi.github.io/TechAPI/v1/cpus/index.json) | Desktop, laptop and server processors | 6,437 | 6,437 | 95% |
| [`/v1/gpus`](https://gettechapi.github.io/TechAPI/v1/gpus/index.json) | Graphics chips | 2,864 | 2,864 | 75% |
| [`/v1/socs`](https://gettechapi.github.io/TechAPI/v1/socs/index.json) | Mobile systems-on-chip | 1,449 | 1,449 | 50% |
| [`/v1/sockets`](https://gettechapi.github.io/TechAPI/v1/sockets/index.json) | CPU sockets | 86 | 86 | 95% |
| [`/v1/chipsets`](https://gettechapi.github.io/TechAPI/v1/chipsets/index.json) | Motherboard chipsets | 726 | 726 | 80% |
| [`/v1/standards`](https://gettechapi.github.io/TechAPI/v1/standards/index.json) | PC-building standards (form factors, memory grades, 80 Plus, M.2, PCIe) | 141 | 141 | 87% |
| [`/v1/smartphones`](https://gettechapi.github.io/TechAPI/v1/smartphones/index.json) | Phones, one record per variant | 97,881 | 43,325 | 27% |
| [`/v1/tablets`](https://gettechapi.github.io/TechAPI/v1/tablets/index.json) | Tablets | 3,777 | 1,630 | 25% |
| [`/v1/laptops`](https://gettechapi.github.io/TechAPI/v1/laptops/index.json) | Laptops | 6,514 | 5,775 | 16% |
| [`/v1/monitors`](https://gettechapi.github.io/TechAPI/v1/monitors/index.json) | Monitors | 440 | 416 | 8% |
| [`/v1/watches`](https://gettechapi.github.io/TechAPI/v1/watches/index.json) | Smartwatches | 601 | 365 | 31% |
| [`/v1/pdas`](https://gettechapi.github.io/TechAPI/v1/pdas/index.json) | PDAs | 470 | 463 | 23% |
| [`/v1/brands`](https://gettechapi.github.io/TechAPI/v1/brands/index.json) | Manufacturers | 3,117 | 3,117 | 6% |
| [`/v1/software`](https://gettechapi.github.io/TechAPI/v1/software/index.json) | Software titles | 42,492 | 42,492 | 67% |
| [`/v1/websites`](https://gettechapi.github.io/TechAPI/v1/websites/index.json) | Websites | 39,930 | 39,930 | 94% |
| [`/v1/device-catalog`](https://gettechapi.github.io/TechAPI/v1/device-catalog/index.json) | Device model numbers and codenames | 20,366 | 20,366 | 0% |
| **Total** | | **227,291** | | **46%** |

PC parts are actively maintained: new processors, graphics cards and chipsets
are added as they launch. The other collections are kept and corrected when a
mistake is reported.

"Products" counts a phone, tablet or laptop once however many storage, RAM or
regional variants it has: the 97,881 smartphone records describe 43,325 phones.
Hardware makes up 121,386 records (63,677 products); the rest are software
titles, websites, model-number entries and brands.

"Verified" means the record was compared with the source it cites and at least
two fields agree and none conflicts. A value no source states is `null`, never
a guess. Video games live in [game-catalog](https://github.com/GetTechAPI/game-catalog)
and engineering-sample CPUs in
[cpu-engineering-samples](https://github.com/GetTechAPI/cpu-engineering-samples).

## Downloads

Do not crawl the API record by record. Each collection has two files made for
bulk use:

| File | Holds | Largest (gzip) |
| --- | --- | --- |
| `v1/<collection>/search.json` | `fields` and one array per record: slug, name, brand, year and a few key specs | smartphones, 1.3 MB |
| `v1/<collection>/all.json` | every full record | device-catalog, 1.5 MB |

`smartphones` is too large for one file: `v1/smartphones/all/index.json` lists
one file per brand. The manifest gives each collection's `search_url` and
`bulk_url`.

Every record is also a plain file under [`data/`](data/), so the whole dataset
is one `git clone` away. A single file at a fixed release can be read through
jsDelivr or raw GitHub:

```text
https://cdn.jsdelivr.net/gh/GetTechAPI/TechAPI@<release tag>/data/socket/lga1700.json
https://raw.githubusercontent.com/GetTechAPI/TechAPI/<release tag>/data/socket/lga1700.json
```

Use these as a fallback when GitHub Pages is unreachable. The path of each
category is listed under [Data](#data) below.

## Stability and versioning

- The `v1` URL shapes above stay.
- A slug is never reused for a different product. Slugs that are removed or
  renamed are listed in the notes of the [release](https://github.com/GetTechAPI/TechAPI/releases) that removes them.
- Fields can be added in any release. A field is removed, or changes meaning,
  only in a new major version.
- Each release is tagged `data-YYYY.MM.DD`.

The full policy is in [`VERSIONING.md`](VERSIONING.md).

## Fields

Every field of every collection, with its type, unit and meaning, and what the
scores mean, is described in the engine's
[field reference](https://github.com/GetTechAPI/TechEngine/blob/main/docs/FIELDS.md).
The same descriptions appear in the [API reference](https://gettechapi.github.io/TechAPI/docs/).

## Found a wrong spec?

[Open a data correction](https://github.com/GetTechAPI/TechAPI/issues/new?template=data_correction.yml)
with the record's slug, the right value and a source. To ask for a missing
device, use [data addition](https://github.com/GetTechAPI/TechAPI/issues/new?template=data_addition.yml).
We aim to answer within a day.

## Projects using the data

Built something with TechAPI? Tell us in
[Show and tell](https://github.com/GetTechAPI/TechAPI/discussions/categories/show-and-tell)
and we will list it here.

## Fair use

There is no key and no rate limit of our own, but the API runs on GitHub
Pages, which has bandwidth limits. Please cache what you fetch, and clone the
repository if you need more than a few thousand records.

## Licence and attribution

Data is licensed **CC-BY-SA 4.0** (see [`data/LICENSE.md`](data/LICENSE.md)):
attribute and share alike. A line you can copy:

```text
Data from TechAPI (https://github.com/GetTechAPI/TechAPI), CC BY-SA 4.0
```

The bundled validator code is [MIT](LICENSE).

## Related repositories

| Repository | What it holds |
| --- | --- |
| [TechEngine](https://github.com/GetTechAPI/TechEngine) | The engine pinned here as a submodule: validation, the static API generator, the collectors and the verification tiers. |
| [game-catalog](https://github.com/GetTechAPI/game-catalog) | Video game records. They moved out of this repo in September 2026; `site/public/v1/games/index.json` points there. |
| [cpu-engineering-samples](https://github.com/GetTechAPI/cpu-engineering-samples) | Engineering-sample CPUs, kept apart from the retail CPUs in `data/cpu/`. |
| [TechMachine](https://github.com/GetTechAPI/TechMachine) | The organisation's repository health check and the scaffolder for new satellite data repos. |

## Contributing

Open a PR **against `develop`** with the new or updated JSON file. That is also
the default branch, so a PR from a fork targets it automatically. The PR
template walks through what to include, and the validator must pass. Every
record, in every category, must include `source_urls` with at least one
canonical reference (vendor product page, Wikipedia infobox, datasheet). The
organisation's [contributing guide](https://github.com/GetTechAPI/.github/blob/main/CONTRIBUTING.md)
has the rest.

## For maintainers

This repository holds the curated **dataset** and the **public site** (Astro
intro and playground). The API server, the collectors, the verification tools
and the static-dump generator live in
[**TechEngine**](https://github.com/GetTechAPI/TechEngine).

### Repository map

```text
data/         # the dataset: one JSON file per record (categories below)
app/          # the bundled validator, standard library only (python -m app.validate)
site/         # the Astro site that GitHub Pages serves, with the generated API
TechEngine/   # the engine, a submodule pinned to one commit: full validator,
              # integrity gate, API dump, collectors and verification
.github/
  workflows/
    pr-checks.yml        # read-only checks on every PR into develop or main
    final-check.yml      # full build and verification of a PR labelled final-check
    collect.yml          # runs one engine collector by hand; uploads a patch
    pages.yml            # builds the API and the site from main and deploys them
  scripts/
    build-api.sh         # validates, then generates site/public/v1 and openapi.json
    check_dump.py        # compares the generated API with data/
    open-collect-pr.sh   # opens the PR for one collect.yml run
```

### Data

Every record is one JSON file named `<slug>.json`. Folder names are singular,
slugs are kebab-case and unique within their category. Counts are as of
the 2026-12-11 release.

| Category | Path under `data/` | Files | Example |
| --- | --- | ---: | --- |
| `brand` | `brand/<country>/<slug>.json` | 3,117 | `brand/kr/samsung.json` |
| `soc` | `soc/<manufacturer>/<year>/<slug>.json` | 1,449 | `soc/qualcomm/2024/snapdragon-8-elite.json` |
| `cpu` | `cpu/<manufacturer>/<year>/<consumer\|enterprise>/<slug>.json` | 6,451 | `cpu/intel/2023/consumer/core-i9-14900k.json` |
| `gpu` | `gpu/<manufacturer>/<year>/<consumer\|enterprise>/<slug>.json` | 2,864 | `gpu/nvidia/2025/consumer/geforce-rtx-5090.json` |
| `socket` | `socket/<slug>.json` | 86 | `socket/lga1156.json` |
| `chipset` | `chipset/<manufacturer>/<slug>.json` | 726 | `chipset/intel/intel-z790.json` |
| `standard` | `standard/<kind>/<slug>.json` | 141 | `standard/motherboard_form_factor/atx.json` |
| `smartphone` | `smartphone/<brand>/<year>/<slug>.json` or `smartphone/<brand>/<year>/<base_model>/<slug>.json` | 97,880 | `smartphone/samsung/2025/galaxy-s25.json` |
| `tablet` | `tablet/<brand>/<year>/<base_model>/<slug>.json` | 3,773 | `tablet/huawei/2020/matepad-t8/matepad-t8.json` |
| `watch` | `watch/<brand>/<year>/<base_model>/<slug>.json` | 598 | `watch/samsung/2024/galaxy-watch-fe/…` |
| `pda` | `pda/<brand>/<year>/<base_model>/<slug>.json` | 470 | `pda/hp/2000/ipaq-h3600/ipaq-h3600-base.json` |
| `laptop` | `laptop/<brand>/<year>/<base_model>/<slug>.json` | 6,514 | `laptop/dell/2017/dell-inspiron-5567/…` |
| `monitor` | `monitor/<brand>/<year>/<base_model>/<slug>.json` | 440 | `monitor/samsung/2023/samsung-m50b/…` |
| `device_catalog` | `device_catalog/<brand>/<slug>.json` | 20,366 | `device_catalog/kazam/kazam-thunder-345-lte.json` |
| `software` | `software/<prefix>/<slug>.json` | 42,492 | `software/sw/sweble.json` |
| `website` | `website/<prefix>/<slug>.json` | 39,930 | `website/pc/pc-gamer-uk.json` |

- `<year>` is the release year, as in the record's `release_date`. A device
  whose source states no release date has `release_date: null` and lives under
  `unknown/` in place of the year. Other specs a source does not state (RAM, OS,
  a monitor's size and resolution) are null as well.
- `<country>` is the brand's ISO 3166 country code in lower case. A brand with
  no sourced country lives under `brand/unknown/`; that is most of them (2,674).
- `<consumer|enterprise>` is a coarse folder split. A CPU record's own `segment`
  field is finer: `desktop`, `laptop`, `hedt` or `server`.
- A CPU, GPU or SoC needs only its name, manufacturer and a source; other specs
  may be null. A chip without a `release_date` lives under `unknown/` in place
  of the year: `soc/<manufacturer>/unknown/<slug>.json`,
  `cpu/<manufacturer>/unknown/<consumer|enterprise>/<slug>.json`. A CPU without
  a `segment` lives at `cpu/<manufacturer>/<year>/unknown/<slug>.json`.
- A chip whose source states the release only to the month or the year keeps a
  full `release_date` with the unstated parts as `01`, and
  `release_date_precision` (`month` or `year`) says so.
- Sockets and chipsets have no year folder. `socket/` is flat because a socket
  shared by several makers has `manufacturer: null`. Their `release_date` may
  be `YYYY`, `YYYY-MM` or `YYYY-MM-DD`, as precise as the source; every other
  category keeps the full date. A chipset lists the sockets it supports by
  slug in `sockets`, and each must exist under `socket/`.
- `standard/` holds PC-building standards taken from tables in English
  Wikipedia (board and PSU form factors, memory speed grades, 80 Plus levels,
  M.2 keys, PCIe generations). `<kind>` names the standard and is the folder;
  the numbers sit in a `specs` object and `source_urls` pins the revision read.
- A CPU's optional `socket_slug` is the slug of its socket record and must
  exist under `socket/`. The free-text `socket` stays as the source wrote it;
  a CPU whose text names a BGA package, several sockets or a socket without a
  record has no `socket_slug`.
- `<base_model>` groups the variants of one model (memory, storage, region).
  About a third of the smartphones (31,093) sit directly in the year folder
  instead.
- `<prefix>` is the first two characters of the slug, or the whole slug when it
  is one character long.
- `device_catalog` lists device identities (model numbers, codenames) whose
  release date is unknown, so it has no year folder.
- `data/_verify/` is not a category. It holds the verification ledger
  (`ledger.jsonl`), the status aggregate (`status.json`) and the caches under
  `state/` that TechEngine's verify tools write. Don't edit it by hand.

### Site

The Astro site lives under `site/` and is the deploy target for GitHub Pages.
[`pages.yml`](.github/workflows/pages.yml) generates the static JSON API from
`main`'s data with the pinned TechEngine at deploy time, checks it against
`data/`, and publishes it with the site. The generated API is not committed;
only the hand-made `site/public/v1/games/index.json` pointer is. To preview the
site with the API locally:

```bash
git submodule update --init TechEngine
python -m pip install -e ./TechEngine
bash .github/scripts/build-api.sh        # validates, then writes site/public/v1
cd site && npm ci && npm run dev
```

### Self-check

A lightweight bundled validator lives at `app/validate.py`:

```bash
python -m app.validate
```

The validator uses only the Python standard library; no install step required.

Every PR into `develop` or `main` runs
[`pr-checks.yml`](.github/workflows/pr-checks.yml): this validator, TechEngine's
validator on the changed records, the integrity gate and, when `site/` changes,
the site build. It has no secrets and reports in the job summary, never in
comments.

For an important PR, a maintainer adds the `final-check` label.
[`final-check.yml`](.github/workflows/final-check.yml) then builds everything
`pages.yml` would publish from the PR and runs TechEngine's Tier 0-3
verification of the changed records. TechEngineBot posts one comment with the
verdict; adding the label again updates that comment. The comment can't mention
anyone or reference other issues: `@` is dropped and `#123` links are broken.

New and refreshed records come from
[`collect.yml`](.github/workflows/collect.yml), which a maintainer runs by hand
from the Actions tab on `develop`. It runs one of TechEngine's collectors
(`ingest`, `refresh` or `promote`) with a read-only token: the run validates
its changes and uploads them as a patch, and never pushes, opens a PR or posts
a comment. The maintainer then runs the helper below by hand. Their account
pushes the run's branch and TechEngineBot opens the PR, so pr-checks runs on
it like on any PR:

```bash
bash .github/scripts/open-collect-pr.sh <run-id>   # from any TechAPI clone
```

TechEngineBot's gh login is kept apart from the maintainer's own. The helper
prints the one-time login command if it is missing.

Each task keeps one open PR on a fixed `collect/*` branch, updated in place by
later runs. Collection never runs on a schedule.

### Branching

This repo follows git-flow:

| Branch | Role |
| --- | --- |
| `main` | Released state. Publishing the site fires on a push here, so it only moves through a release PR. |
| `develop` | Integration. Every data, feature and fix branch targets this. |
| `feat/*`, `data/*`, `fix/*`, `chore/*` | Short-lived work branches, cut from `develop`. |

A release is a PR from `develop` to `main`; merging it deploys the site.
The TechEngine pin and the pinned action SHAs are bumped by hand, in a PR into
`develop` that pr-checks validates like any other; Dependabot is not used.
