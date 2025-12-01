# Mobile Responsive Quick Reference

## Import Statement
```dart
import '/flutter_flow/flutter_flow_util.dart';
```

## Quick Examples

### 1. Responsive Grid (Most Common Use Case)
```dart
ResponsiveGrid(
  phoneColumns: 1,
  tabletColumns: 2,
  desktopColumns: 4,
  mainAxisSpacing: 16.0,
  crossAxisSpacing: 16.0,
  children: myWidgets,
)
```

### 2. Responsive Width/Height
```dart
Container(
  width: responsiveWidth(context, phone: 0.9, tablet: 0.7, desktop: 0.5),
  height: responsiveHeight(context, phone: 0.3, tablet: 0.4, desktop: 0.5),
)
```

### 3. Responsive Padding
```dart
Padding(
  padding: responsivePadding(
    context,
    phone: EdgeInsets.all(8.0),
    tablet: EdgeInsets.all(16.0),
    desktop: EdgeInsets.all(24.0),
  ),
  child: myWidget,
)
```

### 4. Responsive Font Size
```dart
Text(
  'Hello',
  style: TextStyle(
    fontSize: responsiveFontSize(
      context,
      phone: 14.0,
      tablet: 16.0,
      desktop: 18.0,
    ),
  ),
)
```

### 5. Responsive Row/Column Switch
```dart
ResponsiveRowColumn(
  useColumnOnMobile: true,  // Stacks vertically on mobile
  spacing: 16.0,
  children: [Widget1(), Widget2(), Widget3()],
)
```

### 6. Responsive Visibility
```dart
if (responsiveVisibility(
  context: context,
  phone: false,      // Hide on phone
  tablet: true,      // Show on tablet
  desktop: true,     // Show on desktop
)) {
  return DesktopOnlyWidget();
}
```

### 7. Device Type Checks
```dart
if (isMobile(context)) {
  // Mobile-specific code
} else if (isDesktop(context)) {
  // Desktop-specific code
}
```

### 8. Different Layouts Per Device
```dart
ResponsiveWrapper(
  phone: MobileLayout(),
  tablet: TabletLayout(),
  desktop: DesktopLayout(),
)
```

### 9. Responsive Dialog
```dart
showDialog(
  context: context,
  builder: (context) => ResponsiveDialog(
    title: 'My Dialog',
    child: MyDialogContent(),
    actions: [OkButton(), CancelButton()],
  ),
);
```

### 10. Responsive Card
```dart
ResponsiveCard(
  padding: responsivePadding(context,
    phone: EdgeInsets.all(12.0),
    desktop: EdgeInsets.all(20.0),
  ),
  child: myContent,
)
```

## Common Patterns

### Dashboard Layout
```dart
Column(
  children: [
    ResponsiveDashboardHeader(
      userName: 'John Doe',
      userImageUrl: imageUrl,
    ),
    ResponsiveSectionTitle(title: 'Dashboard'),
    ResponsiveDashboardGrid(
      children: dashboardCards,
    ),
  ],
)
```

### Form Layout
```dart
ResponsiveFormSection(
  title: 'Personal Information',
  children: [
    ResponsiveFormRow(
      children: [
        ResponsiveFormField(
          label: 'First Name',
          required: true,
          child: TextFormField(...),
        ),
        ResponsiveFormField(
          label: 'Last Name',
          required: true,
          child: TextFormField(...),
        ),
      ],
    ),
  ],
)
```

### List Items
```dart
ResponsiveListTile(
  leading: Icon(Icons.person),
  title: 'John Doe',
  subtitle: 'john@example.com',
  trailing: Icon(Icons.arrow_forward),
  onTap: () {},
)
```

## Breakpoints
- Phone: < 479px
- Tablet: 479px - 767px
- Tablet Landscape: 767px - 991px
- Desktop: > 991px

## Helper Functions
```dart
// Device checks
isPhone(context)
isTablet(context)
isTabletLandscape(context)
isDesktop(context)
isMobile(context)  // phone or tablet

// Get device type
getDeviceType(context)  // Returns DeviceType enum

// Responsive value (works with any type)
responsiveValue<T>(context, phone: val1, tablet: val2, desktop: val3)

// Specific helpers
responsiveSpacing(context, phone: 8.0, desktop: 16.0)
responsiveFontSize(context, phone: 14.0, desktop: 16.0)
responsiveWidth(context, phone: 1.0, desktop: 0.8)
responsiveHeight(context, phone: 1.0, desktop: 0.8)
responsiveGridColumns(context, phone: 1, desktop: 4)
responsivePadding(context, phone: EdgeInsets.all(8.0), ...)
```

## Migration Checklist

- [ ] Replace fixed widths with responsiveWidth()
- [ ] Replace fixed heights with responsiveHeight()
- [ ] Replace GridView with ResponsiveGrid
- [ ] Replace Rows with ResponsiveRowColumn where appropriate
- [ ] Add responsive padding using responsivePadding()
- [ ] Update font sizes with responsiveFontSize()
- [ ] Add device-specific visibility with responsiveVisibility()
- [ ] Replace dialogs with ResponsiveDialog
- [ ] Test on all breakpoints

## Testing
Use Chrome DevTools or Flutter DevTools to test:
1. Phone view (< 479px)
2. Tablet view (500px - 700px)
3. Tablet landscape (800px - 900px)
4. Desktop view (> 1000px)

## Tips
1. Always test on smallest screen first (mobile-first approach)
2. Use percentage-based widths for flexibility
3. Stack elements vertically on mobile, horizontal on desktop
4. Reduce padding/spacing on mobile devices
5. Use smaller font sizes on mobile
6. Consider hiding non-essential elements on mobile
7. Use full-width dialogs on mobile, centered on desktop
8. Reduce grid columns on smaller screens
