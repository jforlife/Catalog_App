# Product Catalog (`catalog_app`)

A responsive Flutter product catalog app built for a matcha drinks menu, with Philippine Peso (`₱`) pricing, light/dark theme switching, and product detail views.

## Layout Choices & Breakpoints

I used `LayoutBuilder` on the main catalog screen so the layout adapts smoothly to the actual window width instead of relying on fixed device assumptions. Under `600` pixels, the app renders a vertical `ListView.builder` of compact `ProductTile` rows so drink names, prices, and thumbnails stay easy to scan and scroll on narrow screens. Between `600` and `839` pixels, it switches to a 2-column `GridView.builder` of `ProductCard` widgets, and at `840` pixels or wider it expands to a 3-column grid to make better use of tablet and desktop space without stretching the cards. Wrapping product images in `AspectRatio` keeps their proportions consistent across breakpoints, while using `SingleChildScrollView` on the detail page prevents content overflow when viewing longer descriptions or larger text sizes.

## Screenshots

| View | File |
| :--- | :--- |
| List layout (`< 600` px) | `screenshots/List Layout.png` |
| Two-column grid (`600`–`839` px) | `screenshots/Two Column Grid.png` |
| Three-column grid (`>= 840` px) | `screenshots/Three Column Grid.png` |
| Product detail screen | `screenshots/Detail Screen.png` |
| Dark mode | `screenshots/Dark Mode.png` |

## Running the App

```bash
flutter pub get
flutter run -d chrome