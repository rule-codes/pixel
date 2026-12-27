# pixel

Use this package when a picture is held as eight-bit pixels in memory: a frame from a movie, a window's capture, a framework's BGRA8 buffer.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/pixel", branch: "main")`
- `.product(name: "Pixel", package: "pixel")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Pixel` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Pixel

- `Pixel` (enum)
- `Pixel.BGRA` (struct)
- `Pixel.BGRA.Error` (enum)
