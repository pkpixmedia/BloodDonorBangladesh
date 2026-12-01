# Blood Donor Bangladesh — Fresh Starter (Legacy IT)

This is a clean starter package for building a demo Android APK with GitHub Actions. It has one workflow file only.

## Important: demo UI only
The app screens contain sample/demo donor and request data. Login, real donor database, live search, phone calls, notifications, and submitting requests are not connected yet. Do not use this demo for real medical/donor matching.

## Upload to GitHub
1. Download and extract this ZIP locally.
2. Create a NEW GitHub repository named `blood-donor-bangladesh` (Private recommended). Do not initialize with README.
3. Open the extracted folder `bdb_fresh` and select its contents (Ctrl+A), including the hidden `.github` folder.
4. In the empty GitHub repository, click Add file > Upload files, drag all selected contents into the page, and commit.
5. Confirm the root shows `lib`, `pubspec.yaml`, `.github`, and `README.md`.
6. Click Actions > Build Android APK > Run workflow.
7. Wait for green success. Open the run, scroll to Artifacts, download `Blood-Donor-Bangladesh-APK`, unzip it, and install `app-release.apk` on Android.

## Workflow file
`.github/workflows/build-apk.yml` explicitly sets up Java and Flutter before creating the Android project, resolving dependencies, and building the release APK.
