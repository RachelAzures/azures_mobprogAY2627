# Metama

## Laboratory Discussion

### Managing posts efficiently

The newsfeed stores its sample content as a list of `_Post` records in
`lib/screens/newsfeed_screen.dart`. Each record holds the author's name, post
text, a `DateTime`, like count, and an optional image path. `ListView.builder`
creates a reusable `NewsfeedCard` for each record, so adding or editing a post
only requires changing the data instead of duplicating the card layout. Dates
are formatted for display by `_formatDate`.

Images are assigned per post through `imageSource` and displayed by the shared
`PostImage` widget. A missing image path produces no attachment area, keeping
text-only posts compact. The supplied images are mapped as follows:

- Gehlee Dangca: `assets/images/closer.png`
- Jamie Cruz: `assets/images/food.png`
- Kyle Smith: `assets/images/holiday.png`
- Taylor Kim: `assets/images/sunshine.png`

### Managing notifications efficiently

The notification screen stores its 20 sample entries as `_NotificationData`
records. `ListView.separated` builds each entry with the reusable
`NotificationWidget` and adds a divider between entries. This keeps the layout
in one place while allowing each notification's name, post, and description to
vary independently.

### Enhancements completed

- Made newsfeed cards clickable and opened each post in a reusable detail
  screen showing the author, date, image, content, and action buttons.
- Added image avatars to notification entries and retained the person icon as
  a fallback for notifications without an assigned image.
- Added interactive like buttons that increment or decrement the like count
  and show a green outline and filled thumb when selected.
- Added 10 dated feed posts with like counts and optional images.
- Added 20 notifications.
- Added Home, Notifications, and Profile navigation items.
- Made the app bar title follow the selected page: Metama, Notifications, or
  Profile. The title stays in sync whether the user taps a navigation item or
  swipes between pages.
- Renamed the app to Metama in the Flutter, Android, and web app metadata.
- Applied the six-color palette from `lib/constants.dart`.
- Added a profile screen using `virgo.png` for the avatar and `aster.png`
  for the banner.
- Changed the profile identity to Rachel Azures.
- Replaced the Photos tab placeholder tiles with a two-column
  `GridView.count` containing six sample containers.

### Challenges and solutions

The main challenge was supporting varied post content without repeating widget
code. The `_Post` data model and `ListView.builder` keep post data separate from
the shared card layout. Optional images are handled with a nullable image path,
so image posts can use different assets while text-only posts render without an
empty image box.

Another challenge was keeping the app bar title and selected bottom navigation
item synchronized during both taps and page swipes. The bottom navigation tap
updates the page controller, and the `PageView` callback updates the selected
index and title. Finally, the palette values use Flutter's ARGB `Color`
notation (`0xFFRRGGBB`) so each hex color is parsed correctly.
