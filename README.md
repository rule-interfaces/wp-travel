# wp-travel

Use this package when a program reads the data that the WordPress plugin WP Travel writes into a trip's page: the pricings and dates of a trip, typed. WP Travel localizes one object on a trip's page, as `var _wp_travel = {…};` in an inline script. `WP Travel.Localized` reads that object from its JSON value; [wordpress](https://github.com/rule-interfaces/wordpress) gives the objects a script localizes, as `WordPress.Localized`. This package is unofficial and not affiliated with WP Travel.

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

## Model

- `WP Travel.Localized` is the object: `currency`, an `ISO.4217.Code`, and `trip`, the member `trip_data`. Every other member is skipped.
- `WP Travel.Trip` holds `pricings`, and `dates` when the trip has fixed departures; a trip without them has no member `dates`, which reads as `nil`.
- `WP Travel.Pricing` is one pricing, such as a room: `id`, `title` and `categories`. `title` is the text as the site wrote it, with its HTML character references.
- `WP Travel.Pricing.Category` is the price of one category of traveller: `regular` (`regular_price`), `sale` (`is_sale`), `reduced` (`sale_price`), `per` (`price_per`) and `id`.
- `WP Travel.Date` is one item of `dates`: `start` (`start_date`) and `end` (`end_date`) as `ISO.8601.CalendarDate`, `pricings` (`pricing_ids`), `recurring` (`is_recurring`), `years`, `months`, `title` and `id`.
- An id is its own type over `Cardinal`: `WP Travel.Pricing.ID`, `WP Travel.Pricing.Category.ID` and `WP Travel.Date.ID`.

## Laws

- WP Travel writes an amount as text. A text that is empty reads as `nil`, any other text reads as a `Decimal.Format128`, and a text that is no decimal is refused.
- WP Travel writes `pricing_ids` as one text of ids joined by commas, such as `"4,5"`. Spaces around an id are allowed, an empty text is no ids, and an id that is no number is refused.
- `price_per`, `years` and `months` are open sets: a value reads as itself. `.person`, `.group`, `Years.every` (`every_year`) and `Months.every` (`every_month`) name the values WP Travel writes now.
- A member that a site leaves out reads as `nil` for `id`, `title`, `per`, `years` and `months`. Every other member named here is required.
- A value written back as JSON reads as the same value.
