import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Responsive form field layout that adapts to screen size
class ResponsiveFormField extends StatelessWidget {
  final Widget child;
  final String? label;
  final bool required;
  final double? phoneWidth;
  final double? tabletWidth;
  final double? desktopWidth;

  const ResponsiveFormField({
    super.key,
    required this.child,
    this.label,
    this.required = false,
    this.phoneWidth,
    this.tabletWidth,
    this.desktopWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: phoneWidth ?? 
             (isMobile(context) ? double.infinity : tabletWidth ?? desktopWidth),
      padding: responsivePadding(
        context,
        phone: EdgeInsets.symmetric(vertical: 8.0),
        tablet: EdgeInsets.symmetric(vertical: 10.0),
        desktop: EdgeInsets.symmetric(vertical: 12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: EdgeInsets.only(bottom: 8.0),
              child: Row(
                children: [
                  Text(
                    label!,
                    style: TextStyle(
                      fontSize: responsiveFontSize(
                        context,
                        phone: 14.0,
                        tablet: 15.0,
                        desktop: 16.0,
                      ),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (required)
                    Text(
                      ' *',
                      style: TextStyle(color: Colors.red),
                    ),
                ],
              ),
            ),
          child,
        ],
      ),
    );
  }
}

/// Responsive form row that stacks on mobile, side-by-side on desktop
class ResponsiveFormRow extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const ResponsiveFormRow({
    super.key,
    required this.children,
    this.spacing = 16.0,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveRowColumn(
      useColumnOnMobile: true,
      spacing: spacing,
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children
          .map((child) => isMobile(context) ? child : Expanded(child: child))
          .toList(),
    );
  }
}

/// Responsive form section with title
class ResponsiveFormSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final EdgeInsets? padding;
  final bool showDivider;

  const ResponsiveFormSection({
    super.key,
    required this.title,
    required this.children,
    this.padding,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          responsivePadding(
            context,
            phone: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            tablet: EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
            desktop: EdgeInsets.symmetric(vertical: 20.0, horizontal: 32.0),
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: responsiveFontSize(
                context,
                phone: 18.0,
                tablet: 20.0,
                desktop: 22.0,
              ),
              fontWeight: FontWeight.bold,
            ),
          ),
          if (showDivider)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Divider(thickness: 1.0),
            ),
          ...children,
        ],
      ),
    );
  }
}

/// Responsive dialog wrapper
class ResponsiveDialog extends StatelessWidget {
  final Widget child;
  final String? title;
  final List<Widget>? actions;
  final EdgeInsets? contentPadding;

  const ResponsiveDialog({
    super.key,
    required this.child,
    this.title,
    this.actions,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    final isFullScreen = isMobile(context);

    if (isFullScreen) {
      return Dialog.fullscreen(
        child: Scaffold(
          appBar: title != null
              ? AppBar(
                  title: Text(title!),
                  leading: IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  actions: actions,
                )
              : null,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: contentPadding ?? EdgeInsets.all(16.0),
              child: child,
            ),
          ),
        ),
      );
    }

    return Dialog(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: responsiveValue<double>(
            context: context,
            phone: MediaQuery.of(context).size.width * 0.9,
            tablet: 600,
            desktop: 800,
          ),
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null)
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title!,
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            Flexible(
              child: SingleChildScrollView(
                padding: contentPadding ?? EdgeInsets.all(16.0),
                child: child,
              ),
            ),
            if (actions != null && actions!.isNotEmpty)
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Responsive card with adaptive padding and styling
class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double? elevation;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const ResponsiveCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.elevation,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final widget = Card(
      color: backgroundColor,
      elevation: elevation ?? 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          responsiveValue<double>(
            context: context,
            phone: 8.0,
            tablet: 12.0,
            desktop: 16.0,
          ),
        ),
      ),
      child: Padding(
        padding: padding ??
            responsivePadding(
              context,
              phone: EdgeInsets.all(12.0),
              tablet: EdgeInsets.all(16.0),
              desktop: EdgeInsets.all(20.0),
            ),
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          responsiveValue<double>(
            context: context,
            phone: 8.0,
            tablet: 12.0,
            desktop: 16.0,
          ),
        ),
        child: widget,
      );
    }

    return widget;
  }
}

/// Responsive app bar with adaptive height and styling
class ResponsiveAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final Color? backgroundColor;

  const ResponsiveAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: responsiveFontSize(
            context,
            phone: 18.0,
            tablet: 20.0,
            desktop: 22.0,
          ),
        ),
      ),
      leading: leading,
      actions: actions,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      elevation: 0,
      toolbarHeight: responsiveValue<double>(
        context: context,
        phone: 56.0,
        tablet: 64.0,
        desktop: 72.0,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56.0);
}

/// Responsive list tile with adaptive font sizes
class ResponsiveListTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ResponsiveListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      title: Text(
        title,
        style: TextStyle(
          fontSize: responsiveFontSize(
            context,
            phone: 14.0,
            tablet: 15.0,
            desktop: 16.0,
          ),
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(
                fontSize: responsiveFontSize(
                  context,
                  phone: 12.0,
                  tablet: 13.0,
                  desktop: 14.0,
                ),
              ),
            )
          : null,
      trailing: trailing,
      onTap: onTap,
      contentPadding: responsivePadding(
        context,
        phone: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        tablet: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        desktop: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
    );
  }
}
