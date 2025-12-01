# Mobile Responsive Migration Examples

## Example 1: Dashboard Grid

### Before (Fixed Layout)
```dart
GridView.count(
  crossAxisCount: 4,  // Always 4 columns, breaks on mobile
  mainAxisSpacing: 16.0,
  crossAxisSpacing: 16.0,
  children: [
    DashboardCard(title: 'DMS'),
    DashboardCard(title: 'HR'),
    DashboardCard(title: 'Payroll'),
    DashboardCard(title: 'PMS'),
  ],
)
```

### After (Responsive Layout)
```dart
ResponsiveGrid(
  phoneColumns: 1,              // 1 column on mobile
  tabletColumns: 2,             // 2 columns on tablet
  tabletLandscapeColumns: 3,    // 3 columns on tablet landscape
  desktopColumns: 4,            // 4 columns on desktop
  mainAxisSpacing: responsiveSpacing(context, phone: 12.0, desktop: 16.0),
  crossAxisSpacing: responsiveSpacing(context, phone: 12.0, desktop: 16.0),
  children: [
    ResponsiveDashboardCard(
      title: 'DMS',
      subtitle: 'Document Management',
      icon: Icons.message_rounded,
    ),
    ResponsiveDashboardCard(
      title: 'HR',
      subtitle: 'Human Resources',
      icon: Icons.people,
    ),
    ResponsiveDashboardCard(
      title: 'Payroll',
      subtitle: 'Payroll Management',
      icon: Icons.money,
    ),
    ResponsiveDashboardCard(
      title: 'PMS',
      subtitle: 'Performance Management',
      icon: Icons.assessment,
    ),
  ],
)
```

**Result:**
- Mobile (< 479px): Cards stack vertically (1 column)
- Tablet (479-767px): 2 columns
- Tablet Landscape (767-991px): 3 columns  
- Desktop (> 991px): 4 columns

---

## Example 2: Form Layout

### Before (Fixed Layout)
```dart
Row(
  children: [
    Expanded(
      child: TextFormField(
        decoration: InputDecoration(labelText: 'First Name'),
      ),
    ),
    SizedBox(width: 16.0),
    Expanded(
      child: TextFormField(
        decoration: InputDecoration(labelText: 'Last Name'),
      ),
    ),
  ],
)
```
**Problem:** On mobile, fields are too narrow side-by-side.

### After (Responsive Layout)
```dart
ResponsiveFormRow(
  spacing: 16.0,
  children: [
    ResponsiveFormField(
      label: 'First Name',
      required: true,
      child: TextFormField(
        decoration: InputDecoration(
          hintText: 'Enter first name',
        ),
      ),
    ),
    ResponsiveFormField(
      label: 'Last Name',
      required: true,
      child: TextFormField(
        decoration: InputDecoration(
          hintText: 'Enter last name',
        ),
      ),
    ),
  ],
)
```

**Result:**
- Mobile: Fields stack vertically (full width each)
- Desktop: Fields side-by-side (50% width each)

---

## Example 3: Container Width

### Before (Fixed Width)
```dart
Container(
  width: 800,  // Too wide for mobile, too narrow for 4K
  padding: EdgeInsets.all(24.0),
  child: content,
)
```

### After (Responsive Width)
```dart
Container(
  width: responsiveWidth(
    context,
    phone: 0.95,      // 95% of screen on mobile
    tablet: 0.85,     // 85% on tablet
    desktop: 0.6,     // 60% on desktop (max 800px equivalent on 1366px)
  ),
  padding: responsivePadding(
    context,
    phone: EdgeInsets.all(12.0),
    tablet: EdgeInsets.all(16.0),
    desktop: EdgeInsets.all(24.0),
  ),
  child: content,
)
```

**Result:**
- Adapts to screen size
- Never too wide or too narrow
- Appropriate padding for device

---

## Example 4: Dialog

### Before (Fixed Dialog)
```dart
showDialog(
  context: context,
  builder: (context) => Dialog(
    child: Container(
      width: 600,  // Too wide for mobile
      child: Column(
        children: [
          Text('Title'),
          content,
          Row(
            children: [
              TextButton(child: Text('Cancel')),
              ElevatedButton(child: Text('OK')),
            ],
          ),
        ],
      ),
    ),
  ),
);
```

### After (Responsive Dialog)
```dart
showDialog(
  context: context,
  builder: (context) => ResponsiveDialog(
    title: 'Title',
    child: content,
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancel'),
      ),
      ElevatedButton(
        onPressed: handleSubmit,
        child: Text('OK'),
      ),
    ],
  ),
);
```

**Result:**
- Mobile: Full-screen dialog with app bar
- Desktop: Centered modal dialog (max 800px)

---

## Example 5: Typography

### Before (Fixed Font Sizes)
```dart
Text(
  'Welcome',
  style: TextStyle(
    fontSize: 32.0,  // Too large on mobile
    fontWeight: FontWeight.bold,
  ),
)
```

### After (Responsive Font Size)
```dart
ResponsiveText(
  'Welcome',
  phoneFontSize: 24.0,
  tabletFontSize: 28.0,
  desktopFontSize: 32.0,
  fontWeight: FontWeight.bold,
)

// Or with existing TextStyle
Text(
  'Welcome',
  style: TextStyle(
    fontSize: responsiveFontSize(
      context,
      phone: 24.0,
      tablet: 28.0,
      desktop: 32.0,
    ),
    fontWeight: FontWeight.bold,
  ),
)
```

**Result:**
- Readable on all devices
- Proportional to screen size
- No text overflow

---

## Example 6: Navigation/Visibility

### Before (Always Visible)
```dart
Row(
  children: [
    Text('Dashboard'),
    Spacer(),
    IconButton(icon: Icon(Icons.search)),
    IconButton(icon: Icon(Icons.filter)),
    IconButton(icon: Icon(Icons.settings)),
    IconButton(icon: Icon(Icons.notifications)),
  ],
)
```
**Problem:** Too many icons on mobile.

### After (Conditional Visibility)
```dart
Row(
  children: [
    if (isMobile(context))
      IconButton(
        icon: Icon(Icons.menu),
        onPressed: () => Scaffold.of(context).openDrawer(),
      ),
    Text('Dashboard'),
    Spacer(),
    IconButton(icon: Icon(Icons.search)),
    if (responsiveVisibility(
      context: context,
      phone: false,
      tablet: true,
      desktop: true,
    ))
      IconButton(icon: Icon(Icons.filter)),
    if (!isMobile(context))
      IconButton(icon: Icon(Icons.settings)),
    IconButton(icon: Icon(Icons.notifications)),
  ],
)
```

**Result:**
- Mobile: Menu button, search, notifications only
- Tablet: Add filter button
- Desktop: All buttons visible

---

## Example 7: Card Layout

### Before (Fixed Card)
```dart
Card(
  child: Padding(
    padding: EdgeInsets.all(20.0),
    child: Column(
      children: [
        Icon(Icons.person, size: 48.0),
        SizedBox(height: 16.0),
        Text('John Doe', style: TextStyle(fontSize: 20.0)),
        Text('Software Engineer', style: TextStyle(fontSize: 14.0)),
      ],
    ),
  ),
)
```

### After (Responsive Card)
```dart
ResponsiveCard(
  padding: responsivePadding(
    context,
    phone: EdgeInsets.all(12.0),
    desktop: EdgeInsets.all(20.0),
  ),
  child: Column(
    children: [
      Icon(
        Icons.person,
        size: responsiveValue<double>(
          context: context,
          phone: 36.0,
          desktop: 48.0,
        ),
      ),
      ResponsiveSizedBox(
        phoneHeight: 12.0,
        desktopHeight: 16.0,
      ),
      ResponsiveText(
        'John Doe',
        phoneFontSize: 16.0,
        desktopFontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
      ResponsiveText(
        'Software Engineer',
        phoneFontSize: 12.0,
        desktopFontSize: 14.0,
      ),
    ],
  ),
)
```

**Result:**
- Smaller padding and icons on mobile
- Larger, more spacious on desktop
- Proportional to device size

---

## Example 8: Page Layout

### Before (Fixed Sidebar)
```dart
Row(
  children: [
    Container(
      width: 250,
      child: NavigationSidebar(),  // Always visible
    ),
    Expanded(
      child: PageContent(),
    ),
  ],
)
```

### After (Responsive Layout)
```dart
ResponsiveWrapper(
  phone: Scaffold(
    drawer: Drawer(child: NavigationSidebar()),
    body: PageContent(),
  ),
  desktop: Row(
    children: [
      Container(
        width: 250,
        child: NavigationSidebar(),
      ),
      Expanded(
        child: PageContent(),
      ),
    ],
  ),
)
```

**Result:**
- Mobile: Drawer navigation (hamburger menu)
- Desktop: Persistent sidebar

---

## Performance Tips

1. **Use const constructors** where possible
2. **Avoid rebuilding** on every frame
3. **Cache responsive values** if used multiple times:
   ```dart
   final padding = responsivePadding(context, ...);
   // Use padding multiple times
   ```
4. **Use LayoutBuilder** for complex responsive logic:
   ```dart
   LayoutBuilder(
     builder: (context, constraints) {
       if (constraints.maxWidth < kBreakpointSmall) {
         return MobileLayout();
       }
       return DesktopLayout();
     },
   )
   ```

## Testing Checklist

- [ ] Test on real mobile device (< 400px width)
- [ ] Test on tablet (500px - 700px)
- [ ] Test on laptop (1366px)
- [ ] Test on desktop (1920px)
- [ ] Test on ultra-wide (2560px+)
- [ ] Test rotation (portrait/landscape)
- [ ] Test with browser zoom (50% - 200%)
- [ ] Test touch interactions on mobile
- [ ] Test keyboard navigation on desktop
- [ ] Verify no horizontal scroll
- [ ] Check text readability on all sizes
- [ ] Verify images scale properly
- [ ] Test form usability on mobile
