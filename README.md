# Made in Abyss modding documentation

Public modding guides and an SDK API reference for Unreal Engine 4.25.4. This repository contains documentation, not the game or SDK archive.

## Preview locally

Install Python 3.11 or later, create a virtual environment, then run:

```sh
python -m pip install -r requirements.txt
python -m mkdocs serve
```

Use the preview address printed by MkDocs. Run `python -m mkdocs build --strict` to check the site before publishing.

## Publish with GitHub Pages

1. Create a GitHub repository and upload the contents of this folder, including `.github/workflows/docs.yml`.
2. In repository **Settings → Pages → Build and deployment**, choose **GitHub Actions**.
3. Run the **Publish documentation** workflow from the Actions tab. Subsequent pushes to `main` rebuild the site automatically. Adjust the workflow branch if your default branch differs.

The deployment URL appears in the workflow's `github-pages` environment. No machine-specific configuration or local data service is required.

## Editing

Pages are under `docs/`. Navigation and theme settings are in `mkdocs.yml`. Write for a reader who has not seen any development conversation. Keep examples portable and avoid local paths, test receipts, personal details and release-operation history.

## Rights

This is unofficial documentation. Game names and third-party material belong to their respective owners. No license for game assets or source is granted by this repository. Choose an appropriate license for your own documentation before accepting external contributions.

GitHub reference: [Custom workflows for GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages).
