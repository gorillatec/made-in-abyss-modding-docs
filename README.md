# Made in Abyss modding reference

Search the [public documentation site](https://gorillatec.github.io/made-in-abyss-modding-docs/) for classes, inherited fields, Blueprint functions, assets, scripts and recovered native methods. The existing modding guides remain available from the site navigation.

The reference describes Steam build 10136809 and the UE 4.25.4 authoring SDK. Reconstructed methods, editor adapters, declarations and remaining stubs have different evidence levels. See each entry's notes and validate gameplay separately. This repository contains documentation and generated reference text. It does not include the game, playable assets or an SDK distribution.

## Build the site

Install Python 3.11 or later, then run:

```sh
python -m pip install -r requirements.txt
python -m mkdocs build --strict
python tools/assemble_site.py
python tools/check_site.py
python -m http.server --directory site 8000
```

Open `http://localhost:8000/`. MkDocs builds the guides. The assembly step adds the searchable reference and preserves the guide home at `guides-home.html`.

## Update the reference

The public data is a snapshot of the local SDK's recovery catalogs. To prepare a new snapshot, provide a local SDK path and choose a new output directory outside the SDK:

```sh
python tools/export.py --sdk /path/to/MadeInAbyssModdingKit --out /path/to/public-data-next --report /path/to/export-report.json
```

Review the report and exported content before replacing `public-data/`. The exporter excludes the large SQLite databases and local operational files, checks the text and compressed shards for sensitive data, and builds a fresh search index. It does not push changes or publish local data. Changes committed to `main` are built and deployed by the existing GitHub Actions workflow.

The public class browser works as a static site. The Windows background updater in the SDK is local to that computer and does not automatically upload private files to GitHub.
