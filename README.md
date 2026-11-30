
# Responsive Gaming Catalog

A Flutter application that displays gaming products in a responsive catalog layout. It uses a vertical list on smaller screens and a grid layout on larger screens.

## Features

- Displays 8 gaming products.
- Responsive list and grid layouts.
- Product details screen.
- Light and dark mode.
- Local product images.
- Accessible image labels and tooltips.

## Responsive Breakpoints

- Below 600px: Single-column list layout.
- 600px to 839px: Two-column grid layout.
- 840px and above: Three-column grid layout.

The application uses LayoutBuilder to determine the available screen width and automatically select the appropriate layout.

## Technologies Used

- Flutter
- Dart
- Material Design 3

## Screenshots

### List Layout
![List Layout](screenshots/list_layout.png)

### Two Column Grid
![Two Column Grid](screenshots/two_column_grid.png)

### Three Column Grid
![Three Column Grid](screenshots/three_column_grid.png)

### Product Details
![Product Details](screenshots/product_details.png)

### Dark Mode
![Dark Mode](screenshots/dark_mode.png)
