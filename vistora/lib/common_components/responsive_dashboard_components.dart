import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:google_fonts/google_fonts.dart';

/// Example of a mobile-responsive dashboard card component
/// This demonstrates best practices for responsive design
class ResponsiveDashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const ResponsiveDashboardCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.iconColor = const Color(0xFFF83B46),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ResponsiveContainer(
        phoneWidth: double.infinity,
        tabletWidth: double.infinity,
        desktopWidth: double.infinity,
        phonePadding: EdgeInsets.all(12.0),
        tabletPadding: EdgeInsets.all(16.0),
        desktopPadding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x1A000000),
              offset: Offset(0.0, 2.0),
            )
          ],
          borderRadius: BorderRadius.circular(
            responsiveValue<double>(
              context: context,
              phone: 8.0,
              tablet: 12.0,
              desktop: 16.0,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: iconColor,
              size: responsiveValue<double>(
                context: context,
                phone: 32.0,
                tablet: 40.0,
                desktop: 48.0,
              ),
            ),
            ResponsiveSizedBox(
              phoneHeight: 8.0,
              tabletHeight: 12.0,
              desktopHeight: 16.0,
            ),
            ResponsiveText(
              title,
              phoneFontSize: 16.0,
              tabletFontSize: 18.0,
              desktopFontSize: 20.0,
              fontWeight: FontWeight.w600,
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                    ),
                    color: Color(0xFF14181B),
                    letterSpacing: 0.0,
                  ),
              textAlign: TextAlign.center,
            ),
            ResponsiveSizedBox(
              phoneHeight: 4.0,
              tabletHeight: 6.0,
              desktopHeight: 8.0,
            ),
            ResponsiveText(
              subtitle,
              phoneFontSize: 11.0,
              tabletFontSize: 12.0,
              desktopFontSize: 14.0,
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    font: GoogleFonts.inter(),
                    color: Color(0xFF677681),
                    letterSpacing: 0.0,
                  ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Example of responsive grid layout for dashboard
class ResponsiveDashboardGrid extends StatelessWidget {
  final List<Widget> children;

  const ResponsiveDashboardGrid({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      phoneColumns: 1,
      tabletColumns: 2,
      tabletLandscapeColumns: 3,
      desktopColumns: 4,
      mainAxisSpacing: responsiveSpacing(
        context,
        phone: 12.0,
        tablet: 16.0,
        desktop: 20.0,
      ),
      crossAxisSpacing: responsiveSpacing(
        context,
        phone: 12.0,
        tablet: 16.0,
        desktop: 20.0,
      ),
      childAspectRatio: responsiveValue<double>(
        context: context,
        phone: 1.5,
        tablet: 1.3,
        desktop: 1.2,
      ),
      padding: responsivePadding(
        context,
        phone: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        tablet: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        desktop: EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
      ),
      children: children,
    );
  }
}

/// Example of responsive header/welcome section
class ResponsiveDashboardHeader extends StatelessWidget {
  final String userName;
  final String? userImageUrl;

  const ResponsiveDashboardHeader({
    super.key,
    required this.userName,
    this.userImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: responsivePadding(
        context,
        phone: EdgeInsets.all(12.0),
        tablet: EdgeInsets.all(16.0),
        desktop: EdgeInsets.all(20.0),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF1F4F8),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: responsivePadding(
            context,
            phone: EdgeInsets.all(12.0),
            tablet: EdgeInsets.all(16.0),
            desktop: EdgeInsets.all(20.0),
          ),
          child: ResponsiveRowColumn(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            useColumnOnMobile: false,
            spacing: 16.0,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ResponsiveText(
                      'Welcome back',
                      phoneFontSize: 14.0,
                      tabletFontSize: 16.0,
                      desktopFontSize: 18.0,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.inter(fontWeight: FontWeight.w600),
                            color: Color(0xFF677681),
                            letterSpacing: 0.0,
                          ),
                    ),
                    ResponsiveSizedBox(
                      phoneHeight: 4.0,
                      tabletHeight: 6.0,
                      desktopHeight: 8.0,
                    ),
                    ResponsiveText(
                      userName,
                      phoneFontSize: 18.0,
                      tabletFontSize: 22.0,
                      desktopFontSize: 26.0,
                      fontWeight: FontWeight.w600,
                      style: FlutterFlowTheme.of(context).headlineSmall.override(
                            font: GoogleFonts.sora(fontWeight: FontWeight.w600),
                            color: Color(0xFF14181B),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
              ),
              if (userImageUrl != null)
                Container(
                  width: responsiveValue<double>(
                    context: context,
                    phone: 40.0,
                    tablet: 50.0,
                    desktop: 60.0,
                  ),
                  height: responsiveValue<double>(
                    context: context,
                    phone: 40.0,
                    tablet: 50.0,
                    desktop: 60.0,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFF83B46),
                    image: userImageUrl != null
                        ? DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(userImageUrl!),
                          )
                        : null,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Example of responsive section title
class ResponsiveSectionTitle extends StatelessWidget {
  final String title;

  const ResponsiveSectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: responsivePadding(
        context,
        phone: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        tablet: EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
        desktop: EdgeInsets.symmetric(vertical: 20.0, horizontal: 32.0),
      ),
      child: ResponsiveText(
        title,
        phoneFontSize: 16.0,
        tabletFontSize: 18.0,
        desktopFontSize: 20.0,
        fontWeight: FontWeight.w600,
        style: FlutterFlowTheme.of(context).titleMedium.override(
              font: GoogleFonts.inter(fontWeight: FontWeight.w600),
              color: Color(0xFF14181B),
              letterSpacing: 0.0,
            ),
      ),
    );
  }
}
