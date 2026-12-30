# Lesson 20: Dark and light theme

## What I built
- All colours in one file, `lib/theme/app_colors.dart`.
- `AppTheme` builds the light and dark themes from those colours.
- A `ThemeStore` saves the user's choice (System, Light or Dark) with `shared_preferences`, so it is still there after a restart.
- A demo screen with text, a card and buttons, so the contrast can be seen in both themes.
- `calculations/contrast_check.py` checks each text and button pair against WCAG (4.5:1 for normal text). Results are in `contrast_results.txt`.

## What I learned
(Rewrite this section in your own words before submitting.)
- Keeping colours in one file means a change in one place updates the whole app.
- Dark mode is not the same as inverting the light colours. Some colours need to be adjusted to keep contrast.
- A saved choice has to be read before the first frame, or the app flashes the wrong theme.

## How to run
flutter pub get
flutter run

## Proof
See the `screenshots/` folder and `SCREENSHOTS_TO_TAKE.md`.
