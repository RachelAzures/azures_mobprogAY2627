# azures_mobprog

A new Flutter project.
# azures_mobprog

## Laboratory Discussion

### Integrating `Image` into `newsfeed_card.dart`
To display images cleanly and responsively in `newsfeed_card.dart`, I integrated Flutter's `Image` widget (`Image.asset` for local bundled assets like `assets/images/owl.jpg` and `Image.network` for web URLs) through a reusable `PostImage` widget and a `_buildAvatar` helper:
- **`PostImage` Widget (`lib/widgets/post_image.dart`)**: Wraps `Image.asset` or `Image.network` inside a `ClipRRect` with rounded corners (`ScreenUtil().setSp(6)`), full width (`double.infinity`), responsive height (`ScreenUtil().setHeight(200)`), `fit: BoxFit.cover` so images fill the frame without distortion, and an `errorBuilder` fallback that shows a broken-image placeholder if loading fails.
- **Avatars (`_buildAvatar` in `lib/widgets/newsfeed_card.dart`)**: Uses `ClipOval` with `Image.asset` or `Image.network` (`fit: BoxFit.cover`) and a fallback icon (`Icons.person`) when an image is missing or fails to load.

### Making the Image Dynamic Based on `hasImage`
`NewsfeedCard` accepts an optional `bool? hasImage` property to control whether a post attachment is rendered:
- Inside the card's `Column` layout, a conditional ternary expression checks `hasImage == true`.
- When `hasImage == true`, `newsfeed_card.dart` renders `PostImage(imageSource: 'assets/images/owl.jpg')`.
- When `hasImage` is `false` or `null`, it renders `const SizedBox.shrink()`, which takes up zero visual space so text-only posts don't leave an empty image box or awkward gap.