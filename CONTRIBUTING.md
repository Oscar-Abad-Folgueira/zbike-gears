# Contributing to ZBike Gears

To report a working setup or request a new device, use the [compatibility form](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues/new?template=compatibility.md). You can also [report a bug](https://github.com/Oscar-Abad-Folgueira/zbike-gears/issues/new) with steps, expected behavior and actual results.

## Code changes

1. Fork the repository, create a branch and keep each pull request focused on one change.
2. Follow the [build and test instructions](docs/development.md). Include the Mac architecture, macOS version and checks you ran. State any hardware you could not test.
3. Preserve read-only Bluetooth behavior. Keep trainer control, resistance and firmware changes outside the app. Document how you verified any new packet format.
4. Update both README files for user-facing changes. Use English in the app and source code.
5. Check the diff for private details before opening a pull request. Never upload raw Bluetooth logs, rider names, account data, certificates or compiled apps.

Changes are contributed under the [MIT license](LICENSE). For a security or privacy concern, avoid posting sensitive details in public issues.
