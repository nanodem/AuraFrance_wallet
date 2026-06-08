# AuraFrance_wallet

This repository contains a simple Node.js server for `AuraFrance_wallet`.
The app listens on port `8080` and currently serves the project README from `server.js`.

## Run locally

1. Open PowerShell in `C:\Users\Abonmer\Downloads\AuraFrance_wallet\AuraFrance_wallet`
2. Install dependencies if needed:
   ```powershell
   npm install
   ```
3. Start the app:
   ```powershell
   npm start
   ```
4. Open locally:
   ```text
   http://127.0.0.1:8080
   ```

## Global public access right now

A public tunnel is available through LocalTunnel if the script is running:

```text
https://dry-mole-38.loca.lt
```

If you want a public URL accessible from any device without using your local IP, keep the LocalTunnel process running or use the GitHub deployment option below.

## Permanent deployment via GitHub

This repository already contains a GitHub Actions workflow in `.github/workflows/azure-webapps.yml`.
Once the repo is pushed to GitHub, you can deploy automatically to Azure Web App on each push.

### Steps to deploy via GitHub + Azure

1. Log in with GitHub CLI:
   ```powershell
   gh auth login
   ```
2. Create or connect the repository:
   ```powershell
   gh repo create AuraFrance_wallet --public --source . --remote origin --push
   ```
3. Create an Azure Web App and download the publish profile.
4. Add the publish profile as a GitHub secret named `AZURE_WEBAPP_PUBLISH_PROFILE`.
5. Push to `master`.

After push, GitHub Actions will deploy the app to Azure and keep it running permanently.
The public URL will be similar to:

```text
https://<app-name>.azurewebsites.net
```

### If you want another host

You can also use GitHub with Railway, Render, or another cloud provider. The existing `Dockerfile` is ready for container deployment.

## Useful files

- `server.js` — Node.js Express server entry point
- `package.json` — Node app manifest
- `Dockerfile` — Docker image definition
- `start-aurawallet.ps1` — local startup script that launches the app and a LocalTunnel public URL
- `.github/workflows/azure-webapps.yml` — GitHub Actions workflow for Azure deploy
