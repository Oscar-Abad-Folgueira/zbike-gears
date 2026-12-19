# Testing and packaging

Run from the repository root on a Mac with Swift command line tools. Quit any running copy before rebuilding it.

```sh
sh build.sh
bin="dist/ZBike Gears.app/Contents/MacOS/ZBikeGears"
"$bin" --check-ui
"$bin" --preview --check-ui
```

The checks open the AppKit panel and validate the menu without starting Bluetooth. A logged-in graphical session is required.

For a local diagnostic recording, run the following command. Each JSONL row should include `event` set to `value`, the full uppercase `service` and `char` UUIDs, and `hex` containing 40 hexadecimal digits. The program prints the initial index and each change.

```sh
"$bin" --replay /path/to/private-capture.jsonl
```

Keep recordings outside the repository. For a live smoke test, follow the [installation checklist](../README.md#install). Check both shift directions, automatic arrow dismissal, panel visibility and click-through in your riding app.

## Universal builds

Run `sh scripts/package.sh` to compile arm64 and x86_64, combine them with lipo, embed the icon, sign locally and generate a ZIP and SHA-256 file under `dist/<version>/`. The app in that directory is separate from the development build.

GitHub Actions runs the same script on pushes to main, version tags, pull requests and manual runs. Download the artifact from the run summary. Publishing is manual.

## Release checklist

1. Confirm the version in Info.plist and CHANGELOG.md. Build from the intended commit.
2. Extract the ZIP and run the checks above against that copy. Verify the checksum with `shasum -a 256 -c <archive>.sha256`.
3. Test Launch at Login on an installed copy in Applications. Confirm it starts after signing in, then disable it. Document any untested architecture and signing limits.
4. Attach the ZIP and checksum to a draft release. Review it before publishing. Keep private recordings and signing material out of Git.

## Repository presentation

Run `xcrun swift scripts/social.swift` from the repository root to regenerate [the social preview](images/social-preview.jpg) from the app icon and ride screenshot. After the repository becomes public, choose **Settings → General → Social preview → Edit → Upload an image** and select that file. [GitHub documents the visibility requirements](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/customizing-your-repositorys-social-media-preview).

The download buttons lead to Releases so the same link works across versions. Visitors will see the ZIP once a release is published.
