# wp-travel

Use this package when a program reads the data that the WordPress plugin WP Travel writes into a trip's page: the pricings and dates of a trip, typed.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/wp-travel", branch: "main")`
- `.product(name: "WP Travel", package: "wp-travel")`

## Products

- `WP Travel` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### WP_Travel

- `WP Travel` (enum)
- `WP Travel.Choice` (struct)
- `WP Travel.Coordinates` (struct)
- `WP Travel.Date` (struct)
- `WP Travel.Date.ID` (typealias)
- `WP Travel.Date.Months` (struct)
- `WP Travel.Date.Years` (struct)
- `WP Travel.Duration` (struct)
- `WP Travel.Extra` (enum)
- `WP Travel.Extra.ID` (typealias)
- `WP Travel.Localized` (struct)
- `WP Travel.Pricing` (struct)
- `WP Travel.Pricing.Category` (struct)
- `WP Travel.Pricing.Category.ID` (typealias)
- `WP Travel.Pricing.Category.Per` (struct)
- `WP Travel.Pricing.Category.Term` (struct)
- `WP Travel.Pricing.ID` (typealias)
- `WP Travel.Question` (struct)
- `WP Travel.Tab` (struct)
- `WP Travel.Tab.Custom` (struct)
- `WP Travel.Trip` (struct)
- `WP Travel.Utilities` (struct)
