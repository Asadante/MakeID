# MakeID — ID Card Maker

A generic ID card generator for any organisation. Enter a card holder's details (or a whole batch from Excel) and download the front and back as print-ready PNG files at up to 1200 dpi. Everything runs in the browser on your own computer; nothing is uploaded and no internet connection is needed.

## Get it

Download **MakeID.zip** from the [latest release](../../releases/latest) and extract it. Direct link: `https://github.com/Asadante/MakeID/releases/latest/download/MakeID.zip`

## Use it

- **Windows:** double-click **Start ID Card Maker.bat**. Keep the small window open while you work; close it to stop.
- **macOS / Linux:** run `./start.sh` (needs `python3`).

The launcher serves the folder on `http://localhost` only. You can also open `ID_Card_Maker.html` directly by double-clicking it: everything works except automatic face framing and background replacement, which browsers block on pages opened that way.

In the app:

1. Choose the organisation logo, a watermark emblem and the signature once (remembered on that computer).
2. **Card text** tab: replace the `[Org Name]`, `[Address]` and `[Phone]` placeholders and any other wording. Also remembered.
3. **Card holder** tab: one card at a time.
4. **Batch** tab: download the Excel template, fill one row per card, import it, choose all the photos, and download every card in one ZIP.

## Repository layout

| Path | What it is |
|---|---|
| `app/` | The complete app, exactly as it goes in the ZIP |
| `app/lib/` | QR code, Excel (SheetJS) and photo (MediaPipe) libraries |
| `app/models/` | Face detection and person segmentation models |
| `scripts/fetch-deps.sh` | Downloads any missing file in `app/lib` or `app/models` (pinned versions) |
| `.github/workflows/release.yml` | Packs `app/` into a ZIP and publishes it as a GitHub Release |
| `VERSION` | Major.minor version; the release number adds the build number (e.g. v1.0.12) |

## Releases

Every push to `main` that changes the app runs the **Release** workflow (it can also be started by hand from the Actions tab). It downloads any missing dependency, commits it back to the repository, checks that every file is present, packs `app/` as `MakeID.zip`, and publishes it as the latest release.

## Third-party components

- [qrcode-generator](https://github.com/kazuhikoarase/qrcode-generator) 1.4.4 — MIT
- [SheetJS Community Edition](https://sheetjs.com) 0.20.3 — Apache-2.0
- [MediaPipe Tasks Vision](https://github.com/google-ai-edge/mediapipe) 0.10.14 and its models — Apache-2.0
