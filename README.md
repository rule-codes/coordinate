# coordinate

Use this package when a fixed-dimension tuple of scalars means a position read relative to some origin and axes, and you need to convert between such readings and the points they name.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/coordinate", branch: "main")`
- `.product(name: "Coordinate", package: "coordinate")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Coordinate` (library)

## Traits

- `Tagged`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Coordinate

- `Coordinate` (struct)
- `Coordinate.System` (struct)
