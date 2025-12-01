# Vistora Mobile Responsive Implementation Guide

## Overview
The Vistora application has been enhanced with comprehensive mobile responsiveness features to ensure optimal user experience across all device sizes.

## Responsive Breakpoints

The application uses the following breakpoints:
- **Phone**: < 479px (kBreakpointSmall)
- **Tablet**: 479px - 767px (kBreakpointMedium)
- **Tablet Landscape**: 767px - 991px (kBreakpointLarge)
- **Desktop**: > 991px

## Key Features

### 1. Responsive Helper Functions

#### Device Type Detection
```dart
// Check device type
bool isPhone(BuildContext context)
bool isTablet(BuildContext context)
bool isTabletLandscape(BuildContext context)
bool isDesktop(BuildContext context)
bool isMobile(BuildContext context) // phone or tablet
```

#### Responsive Values
```dart
// Get different values based on screen size
T responsiveValue<T>({
  required BuildContext context,
  required T phone,
  T? tablet,
  T? tabletLandscape,
  T? desktop,
})

// Usage example:
final fontSize = responsiveValue<double>(
  context: context,
  phone: 14.0,
  tablet: 16.0,
  tabletLandscape: 18.0,
  desktop: 20.0,
);
```

#### Responsive Dimensions
```dart
// Spacing
double responsiveSpacing(BuildContext context, {
  double phone = 8.0,
  double? tablet,
  double? tabletLandscape,
  double? desktop,
})

// Font Size
double responsiveFontSize(BuildContext context, {
  double phone = 14.0,
  double? tablet,
  double? tabletLandscape,
  double? desktop,
})

// Width/Height (percentage of screen)
double responsiveWidth(BuildContext context, {
  double phone = 1.0,
  double? tablet,
  double? tabletLandscape,
  double? desktop,
})

// Grid Columns
int responsiveGridColumns(BuildContext context, {
  int phone = 1,
  int? tablet,
  int? tabletLandscape,
  int? desktop,
})

// Padding
EdgeInsets responsivePadding(BuildContext context, {
  EdgeInsets phone = const EdgeInsets.all(8.0),
  EdgeInsets? tablet,
  EdgeInsets? tabletLandscape,
  EdgeInsets? desktop,
})
```

### 2. Responsive Widgets

#### ResponsiveWrapper
Renders different widgets based on screen size:
```dart
ResponsiveWrapper(
  phone: MobileLayout(),
  tablet: TabletLayout(),
  desktop: DesktopLayout(),
)
```

#### ResponsiveContainer
Container with responsive dimensions and padding:
```dart
ResponsiveContainer(
  phoneWidth: 100,
  tabletWidth: 150,
  desktopWidth: 200,
  phonePadding: EdgeInsets.all(8.0),
  tabletPadding: EdgeInsets.all(16.0),
  desktopPadding: EdgeInsets.all(24.0),
  child: YourWidget(),
)
```

#### ResponsiveGrid
Grid with adaptive column count:
```dart
ResponsiveGrid(
  phoneColumns: 1,
  tabletColumns: 2,
  tabletLandscapeColumns: 3,
  desktopColumns: 4,
  mainAxisSpacing: 16.0,
  crossAxisSpacing: 16.0,
  children: [
    // Your grid items
  ],
)
```

#### ResponsiveRowColumn
Switches between Row and Column based on screen size:
```dart
ResponsiveRowColumn(
  useColumnOnMobile: true,
  spacing: 16.0,
  children: [
    Widget1(),
    Widget2(),
    Widget3(),
  ],
)
```

#### ResponsiveText
Text with adaptive font size:
```dart
ResponsiveText(
  'Hello World',
  phoneFontSize: 14.0,
  tabletFontSize: 16.0,
  desktopFontSize: 18.0,
  fontWeight: FontWeight.bold,
)
```

#### ResponsiveSizedBox
SizedBox with responsive dimensions:
```dart
ResponsiveSizedBox(
  phoneHeight: 20.0,
  tabletHeight: 30.0,
  desktopHeight: 40.0,
)
```

### 3. Visibility Control

Hide/show widgets based on device type:
```dart
if (responsiveVisibility(
  context: context,
  phone: false,    // Hide on phone
  tablet: true,    // Show on tablet
  desktop: true,   // Show on desktop
)) {
  return YourWidget();
}
```

## Implementation Guidelines

### Layout Best Practices

1. **Use Responsive Grids**
   - Replace fixed GridView.count with ResponsiveGrid
   - Define appropriate column counts for each device type

2. **Flexible Containers**
   - Use MediaQuery.sizeOf(context).width with percentages
   - Apply responsive padding and margins

3. **Adaptive Typography**
   - Use responsiveFontSize for all text
   - Scale headings appropriately for mobile devices

4. **Navigation**
   - Show drawer/hamburger menu on mobile
   - Use bottom navigation on mobile
   - Keep sidebar navigation for desktop

5. **Form Fields**
   - Stack form fields vertically on mobile
   - Use row layout on desktop when appropriate

6. **Dialog & Modal Sizes**
   - Full-screen or near full-screen modals on mobile
   - Centered fixed-width dialogs on desktop

7. **Images & Media**
   - Use AspectRatio widgets for responsive images
   - Apply BoxFit.cover for proper scaling

### Migration Steps for Existing Pages

1. **Replace Fixed Widths**
   ```dart
   // Before
   Container(width: 400, ...)
   
   // After
   Container(
     width: responsiveWidth(context, 
       phone: 0.95, 
       desktop: 0.4
     ),
     ...
   )
   ```

2. **Replace GridView**
   ```dart
   // Before
   GridView.count(crossAxisCount: 4, ...)
   
   // After
   ResponsiveGrid(
     phoneColumns: 1,
     tabletColumns: 2,
     desktopColumns: 4,
     ...
   )
   ```

3. **Replace Rows with ResponsiveRowColumn**
   ```dart
   // Before
   Row(children: [...])
   
   // After
   ResponsiveRowColumn(
     useColumnOnMobile: true,
     children: [...],
   )
   ```

4. **Add Responsive Padding**
   ```dart
   Padding(
     padding: responsivePadding(
       context,
       phone: EdgeInsets.all(8.0),
       tablet: EdgeInsets.all(16.0),
       desktop: EdgeInsets.all(24.0),
     ),
     child: ...,
   )
   ```

5. **Conditional Layouts**
   ```dart
   ResponsiveWrapper(
     phone: MobileSpecificWidget(),
     desktop: DesktopSpecificWidget(),
   )
   ```

## Testing

Test your responsive layouts on:
- Mobile devices (< 479px)
- Tablets (479px - 767px)
- Tablet landscape (767px - 991px)
- Desktop (> 991px)

Use Flutter DevTools Device Toolbar to test different screen sizes during development.

## Common Patterns

### Dashboard Layout
```dart
ResponsiveGrid(
  phoneColumns: 1,
  tabletColumns: 2,
  desktopColumns: 3,
  children: dashboardCards,
)
```

### Form Layout
```dart
ResponsiveRowColumn(
  useColumnOnMobile: true,
  spacing: 16.0,
  children: [
    Expanded(child: TextFormField(...)),
    Expanded(child: TextFormField(...)),
  ],
)
```

### Header with Actions
```dart
ResponsiveRowColumn(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  useColumnOnMobile: true,
  children: [
    Text('Title'),
    Row(
      children: [
        if (!isMobile(context)) IconButton(...),
        IconButton(...),
      ],
    ),
  ],
)
```

## Additional Resources

- All responsive utilities are exported from `flutter_flow_util.dart`
- Import with: `import '/flutter_flow/flutter_flow_util.dart';`
- Responsive widgets are available automatically when importing flutter_flow_util

## Support

For issues or questions about responsive implementation, refer to:
- Flutter documentation on responsive design
- MediaQuery documentation
- LayoutBuilder for custom responsive logic
