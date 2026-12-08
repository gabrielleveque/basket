<h1 align="center">
  <img src="./assets/icon.png" width="128" />
  <br />
  Basket
</h1>


Basket is a native macOS app built in Swift, running in the background, that appears when needed to move files. Mainly inspired by [Dropover](https://dropoverapp.com).

## Build

Basket needs macOS 26 or later, Xcode and [mise](https://mise.jdx.dev).

```bash
mise install      # xcodegen, swiftformat, swiftlint, xcbeautify
mise run run      # build and launch the Debug app
mise run test     # run the unit tests
```

`Basket.xcodeproj` is generated from `project.yml` (`mise run generate`). Do not edit it by hand.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for how the code is organized.
