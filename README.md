# TWC Labz Triage — GitHub Pages Bundle (Deploy from a Branch)

This folder contains everything needed to host the **TWC Labz Triage** offline-first PWA on **GitHub Pages** using **Deploy from a branch**, paired with the Google Apps Script backend in `../gas/`.

## Files in this folder

- `site/` — Prebuilt, ready-to-push static PWA output (built with `VITE_DEPLOY_TARGET=gh-pages` and `VITE_BASE_PATH=/twc-labz-triage/`), including `index.html`, `404.html`, `.nojekyll`, `manifest.webmanifest`, `sw.js`, Workbox bundle, icons, and the TWC Labz logo.
- `deploy-branch.yml` — **Recommended automated workflow.** Copy to `.github/workflows/deploy-branch.yml` to build on every push to `main` and publish `./dist` directly to the `gh-pages` branch.
- `deploy.yml` — Alternative workflow using GitHub Actions Pages artifact deployment (`Deploy with GitHub Actions`).
- `build-gh-pages.sh` — Local helper script to rebuild `site/` with your exact repository subpath or custom domain.
- `.nojekyll` — Disables Jekyll processing so assets and service worker files serve verbatim.
- `404.html` — SPA fallback redirecting deep links back to the app root (supports both `*.github.io/<repo>/` and custom domains).
- `env.gh-pages.example` — Public build-time environment variable template (zero secrets).
- `CNAME.example` — Optional custom domain template (rename to `CNAME` inside the published branch root).

## Option 1: Automated Push to `gh-pages` Branch (Recommended)

1. Copy `deploy-branch.yml` into your repository at `.github/workflows/deploy-branch.yml`.
2. In your GitHub repo, open **Settings → Actions → General → Workflow permissions** and select **Read and write permissions**.
3. Open **Settings → Secrets and variables → Actions → Variables** (NOT secrets needed here!) and add:
   - `VITE_GAS_WEB_APP_URL` = your GAS Web App `/exec` URL from `../gas/README.md`.
4. Push to `main`. The workflow builds with `VITE_BASE_PATH=/<your-repo-name>/` and publishes straight to the `gh-pages` branch.
5. Open **Settings → Pages**:
   - **Source:** `Deploy from a branch`
   - **Branch:** `gh-pages` / `(root)`
   - Click **Save**.

## Option 2: Manual Push Using the Prebuilt `site/` Folder

- **Using `gh-pages` branch root:** Copy every file inside `site/` (including hidden `.nojekyll`) into the root of your `gh-pages` branch, commit, and push. Set **Settings → Pages → Branch: `gh-pages` / `(root)`**.
- **Using `main` branch `/docs` folder:** Copy every file inside `site/` into a `docs/` folder on your `main` branch, commit, and push. Set **Settings → Pages → Branch: `main` / `/docs`**.

If your GitHub repository name is **not** `twc-labz-triage`, rebuild `site/` first:

```bash
VITE_BASE_PATH=/your-repo-name/ ./deployment/github-pages/build-gh-pages.sh
```

For a **custom domain** (`triage.yourdomain.org`), use `VITE_BASE_PATH=/` and copy `CNAME.example` to `CNAME` in your published branch root.

## Security Reminder

Never put `GEMINI_API_KEY`, `DHIS2_API_TOKEN`, SMS gateway tokens, or WhatsApp access tokens in GitHub Pages build files or `VITE_*` variables. All private keys belong strictly in **Google Apps Script → Project Settings → Script Properties** (`../gas/README.md`).
