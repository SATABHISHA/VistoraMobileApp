import 'package:flutter/material.dart';
import 'flutter_flow_util.dart';

/// A widget that provides responsive layout capabilities
class ResponsiveWrapper extends StatelessWidget {
  final Widget? phone;
  final Widget? tablet;
  final Widget? tabletLandscape;
  final Widget? desktop;
  final Widget? fallback;

  const ResponsiveWrapper({
    super.key,
    this.phone,
    this.tablet,
    this.tabletLandscape,
    this.desktop,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    final deviceType = getDeviceType(context);

    switch (deviceType) {
      case DeviceType.phone:
        return phone ?? fallback ?? SizedBox.shrink();
      case DeviceType.tablet:
        return tablet ?? phone ?? fallback ?? SizedBox.shrink();
      case DeviceType.tabletLandscape:
        return tabletLandscape ?? tablet ?? phone ?? fallback ?? SizedBox.shrink();
      case DeviceType.desktop:
        return desktop ?? tabletLandscape ?? tablet ?? phone ?? fallback ?? SizedBox.shrink();
    }
  }
}

/// A responsive container that adjusts its constraints based on screen size
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? phoneWidth;
  final double? tabletWidth;
  final double? tabletLandscapeWidth;
  final double? desktopWidth;
  final double? phoneHeight;
  final double? tabletHeight;
  final double? tabletLandscapeHeight;
  final double? desktopHeight;
  final EdgeInsets? phonePadding;
  final EdgeInsets? tabletPadding;
  final EdgeInsets? tabletLandscapePadding;
  final EdgeInsets? desktopPadding;
  final Alignment alignment;
  final BoxDecoration? decoration;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.phoneWidth,
    this.tabletWidth,
    this.tabletLandscapeWidth,
    this.desktopWidth,
    this.phoneHeight,
    this.tabletHeight,
    this.tabletLandscapeHeight,
    this.desktopHeight,
    this.phonePadding,
    this.tabletPadding,
    this.tabletLandscapePadding,
    this.desktopPadding,
    this.alignment = Alignment.center,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final width = responsiveValue<double?>(
      context: context,
      phone: phoneWidth,
      tablet: tabletWidth,
      tabletLandscape: tabletLandscapeWidth,
      desktop: desktopWidth,
    );

    final height = responsiveValue<double?>(
      context: context,
      phone: phoneHeight,
      tablet: tabletHeight,
      tabletLandscape: tabletLandscapeHeight,
      desktop: desktopHeight,
    );

    final padding = responsiveValue<EdgeInsets?>(
      context: context,
      phone: phonePadding,
      tablet: tabletPadding,
      tabletLandscape: tabletLandscapePadding,
      desktop: desktopPadding,
    );

    return Container(
      width: width,
      height: height,
      padding: padding,
      alignment: alignment,
      decoration: decoration,
      child: child,
    );
  }
}

/// A responsive grid that adjusts column count based on screen size
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int phoneColumns;
  final int? tabletColumns;
  final int? tabletLandscapeColumns;
  final int? desktopColumns;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final double childAspectRatio;
  final EdgeInsets? padding;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.phoneColumns = 1,
    this.tabletColumns,
    this.tabletLandscapeColumns,
    this.desktopColumns,
    this.mainAxisSpacing = 16.0,
    this.crossAxisSpacing = 16.0,
    this.childAspectRatio = 1.0,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final columns = responsiveGridColumns(
      context,
      phone: phoneColumns,
      tablet: tabletColumns,
      tabletLandscape: tabletLandscapeColumns,
      desktop: desktopColumns,
    );

    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: columns,
      mainAxisSpacing: mainAxisSpacing,
      crossAxisSpacing: crossAxisSpacing,
      childAspectRatio: childAspectRatio,
      padding: padding,
      children: children,
    );
  }
}

/// A responsive row/column that switches between row and column based on screen size
class ResponsiveRowColumn extends StatelessWidget {
  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final bool useColumnOnMobile;
  final double spacing;

  const ResponsiveRowColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.useColumnOnMobile = true,
    this.spacing = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final isMobileDevice = isMobile(context);
    final shouldUseColumn = useColumnOnMobile && isMobileDevice;

    final childrenWithSpacing = spacing > 0
        ? _addSpacing(children, spacing, shouldUseColumn)
        : children;

    if (shouldUseColumn) {
      return Column(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: childrenWithSpacing,
      );
    } else {
      return Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: childrenWithSpacing,
      );
    }
  }

  List<Widget> _addSpacing(List<Widget> children, double spacing, bool isColumn) {
    if (children.isEmpty) return children;

    final spacer = isColumn
        ? SizedBox(height: spacing)
        : SizedBox(width: spacing);

    final result = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      result.add(children[i]);
      if (i < children.length - 1) {
        result.add(spacer);
      }
    }
    return result;
  }
}

/// A responsive text widget that adjusts font size based on screen size
class ResponsiveText extends StatelessWidget {
  final String text;
  final double? phoneFontSize;
  final double? tabletFontSize;
  final double? tabletLandscapeFontSize;
  final double? desktopFontSize;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final Color? color;

  const ResponsiveText(
    this.text, {
    super.key,
    this.phoneFontSize,
    this.tabletFontSize,
    this.tabletLandscapeFontSize,
    this.desktopFontSize,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = responsiveFontSize(
      context,
      phone: phoneFontSize ?? 14.0,
      tablet: tabletFontSize,
      tabletLandscape: tabletLandscapeFontSize,
      desktop: desktopFontSize,
    );

    return Text(
      text,
      style: (style ?? const TextStyle()).copyWith(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// A responsive sized box that adjusts its size based on screen size
class ResponsiveSizedBox extends StatelessWidget {
  final double? phoneWidth;
  final double? tabletWidth;
  final double? tabletLandscapeWidth;
  final double? desktopWidth;
  final double? phoneHeight;
  final double? tabletHeight;
  final double? tabletLandscapeHeight;
  final double? desktopHeight;
  final Widget? child;

  const ResponsiveSizedBox({
    super.key,
    this.phoneWidth,
    this.tabletWidth,
    this.tabletLandscapeWidth,
    this.desktopWidth,
    this.phoneHeight,
    this.tabletHeight,
    this.tabletLandscapeHeight,
    this.desktopHeight,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final width = responsiveValue<double?>(
      context: context,
      phone: phoneWidth,
      tablet: tabletWidth,
      tabletLandscape: tabletLandscapeWidth,
      desktop: desktopWidth,
    );

    final height = responsiveValue<double?>(
      context: context,
      phone: phoneHeight,
      tablet: tabletHeight,
      tabletLandscape: tabletLandscapeHeight,
      desktop: desktopHeight,
    );

    return SizedBox(
      width: width,
      height: height,
      child: child,
    );
  }
}
