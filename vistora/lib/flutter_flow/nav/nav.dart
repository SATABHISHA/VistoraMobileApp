import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => LoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => LoginWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: DashboardWidget.routeName,
          path: DashboardWidget.routePath,
          builder: (context, params) => DashboardWidget(),
        ),
        FFRoute(
          name: Dashboard1Widget.routeName,
          path: Dashboard1Widget.routePath,
          builder: (context, params) => Dashboard1Widget(),
        ),
        FFRoute(
          name: Home1Widget.routeName,
          path: Home1Widget.routePath,
          builder: (context, params) => Home1Widget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          builder: (context, params) => SettingsWidget(
            settingsGridViewCountWeb: params.getParam(
              'settingsGridViewCountWeb',
              ParamType.int,
            ),
            settingsGridViewCountTab: params.getParam(
              'settingsGridViewCountTab',
              ParamType.int,
            ),
            screenWidth: params.getParam(
              'screenWidth',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: CoreHrDemoWidget.routeName,
          path: CoreHrDemoWidget.routePath,
          builder: (context, params) => CoreHrDemoWidget(),
        ),
        FFRoute(
          name: CoreHrWidget.routeName,
          path: CoreHrWidget.routePath,
          builder: (context, params) => CoreHrWidget(),
        ),
        FFRoute(
          name: CoreHrSettingsEmployeeWidget.routeName,
          path: CoreHrSettingsEmployeeWidget.routePath,
          builder: (context, params) => CoreHrSettingsEmployeeWidget(),
        ),
        FFRoute(
          name: CoreHrSettingsEmployee1Widget.routeName,
          path: CoreHrSettingsEmployee1Widget.routePath,
          builder: (context, params) => CoreHrSettingsEmployee1Widget(),
        ),
        FFRoute(
          name: SettingsCoreHrEmployeeWidget.routeName,
          path: SettingsCoreHrEmployeeWidget.routePath,
          builder: (context, params) => SettingsCoreHrEmployeeWidget(),
        ),
        FFRoute(
          name: BlackListComponentWidget.routeName,
          path: BlackListComponentWidget.routePath,
          builder: (context, params) => BlackListComponentWidget(),
        ),
        FFRoute(
          name: CoreHrVendorWidget.routeName,
          path: CoreHrVendorWidget.routePath,
          builder: (context, params) => CoreHrVendorWidget(),
        ),
        FFRoute(
          name: CoreHrBankPaymentWidget.routeName,
          path: CoreHrBankPaymentWidget.routePath,
          builder: (context, params) => CoreHrBankPaymentWidget(),
        ),
        FFRoute(
          name: CoreHrBankWidget.routeName,
          path: CoreHrBankWidget.routePath,
          builder: (context, params) => CoreHrBankWidget(),
        ),
        FFRoute(
          name: CoreHrBankPaymentsPageWidget.routeName,
          path: CoreHrBankPaymentsPageWidget.routePath,
          builder: (context, params) => CoreHrBankPaymentsPageWidget(),
        ),
        FFRoute(
          name: CoreHrCustomerDetailsPageWidget.routeName,
          path: CoreHrCustomerDetailsPageWidget.routePath,
          builder: (context, params) => CoreHrCustomerDetailsPageWidget(),
        ),
        FFRoute(
          name: SatsangWidget.routeName,
          path: SatsangWidget.routePath,
          builder: (context, params) => SatsangWidget(),
        ),
        FFRoute(
          name: EmplloyeeDirectoryWidget.routeName,
          path: EmplloyeeDirectoryWidget.routePath,
          builder: (context, params) => EmplloyeeDirectoryWidget(
            companyName: params.getParam(
              'companyName',
              ParamType.String,
            ),
            corpId: params.getParam(
              'corpId',
              ParamType.String,
            ),
            empPhotoYN: params.getParam(
              'empPhotoYN',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: TestWidget.routeName,
          path: TestWidget.routePath,
          builder: (context, params) => TestWidget(),
        ),
        FFRoute(
          name: EmployeePersonalDetailsWidget.routeName,
          path: EmployeePersonalDetailsWidget.routePath,
          builder: (context, params) => EmployeePersonalDetailsWidget(),
        ),
        FFRoute(
          name: NomineeDetailsWidget.routeName,
          path: NomineeDetailsWidget.routePath,
          builder: (context, params) => NomineeDetailsWidget(),
        ),
        FFRoute(
          name: AutomationRoleManagementWidget.routeName,
          path: AutomationRoleManagementWidget.routePath,
          builder: (context, params) => AutomationRoleManagementWidget(),
        ),
        FFRoute(
          name: AutomationDashboardWidget.routeName,
          path: AutomationDashboardWidget.routePath,
          builder: (context, params) => AutomationDashboardWidget(),
        ),
        FFRoute(
          name: DashboardAutomationWidget.routeName,
          path: DashboardAutomationWidget.routePath,
          builder: (context, params) => DashboardAutomationWidget(
            screenWidth: params.getParam(
              'screenWidth',
              ParamType.int,
            ),
            gridViewCountMobile: params.getParam(
              'gridViewCountMobile',
              ParamType.int,
            ),
            gridViewCountWebTab: params.getParam(
              'gridViewCountWebTab',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: WorkFlowAutomationWidget.routeName,
          path: WorkFlowAutomationWidget.routePath,
          builder: (context, params) => WorkFlowAutomationWidget(),
        ),
        FFRoute(
          name: AutomationTimeOfficeWidget.routeName,
          path: AutomationTimeOfficeWidget.routePath,
          builder: (context, params) => AutomationTimeOfficeWidget(),
        ),
        FFRoute(
          name: AutomationPayrollWidget.routeName,
          path: AutomationPayrollWidget.routePath,
          builder: (context, params) => AutomationPayrollWidget(),
        ),
        FFRoute(
          name: AutomationExpenseWidget.routeName,
          path: AutomationExpenseWidget.routePath,
          builder: (context, params) => AutomationExpenseWidget(),
        ),
        FFRoute(
          name: AutomationPerformanceWidget.routeName,
          path: AutomationPerformanceWidget.routePath,
          builder: (context, params) => AutomationPerformanceWidget(),
        ),
        FFRoute(
          name: AutomationAssetWidget.routeName,
          path: AutomationAssetWidget.routePath,
          builder: (context, params) => AutomationAssetWidget(),
        ),
        FFRoute(
          name: VistoraRegistrationPageWidget.routeName,
          path: VistoraRegistrationPageWidget.routePath,
          builder: (context, params) => VistoraRegistrationPageWidget(),
        ),
        FFRoute(
          name: EmployeesAttendanceListWidget.routeName,
          path: EmployeesAttendanceListWidget.routePath,
          builder: (context, params) => EmployeesAttendanceListWidget(
            filter: params.getParam(
              'filter',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: EmployeeAttendanceDetailsWidget.routeName,
          path: EmployeeAttendanceDetailsWidget.routePath,
          builder: (context, params) => EmployeeAttendanceDetailsWidget(
            empCode: params.getParam(
              'empCode',
              ParamType.String,
            ),
            companyName: params.getParam(
              'companyName',
              ParamType.String,
            ),
            userName: params.getParam(
              'userName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ShiftPolicyWidget.routeName,
          path: ShiftPolicyWidget.routePath,
          builder: (context, params) => ShiftPolicyWidget(),
        ),
        FFRoute(
          name: SettingsShiftPolicyWidget.routeName,
          path: SettingsShiftPolicyWidget.routePath,
          builder: (context, params) => SettingsShiftPolicyWidget(),
        ),
        FFRoute(
          name: LeavePolicyWidget.routeName,
          path: LeavePolicyWidget.routePath,
          builder: (context, params) => LeavePolicyWidget(),
        ),
        FFRoute(
          name: AutomationWorkFlowRecruitmentWidget.routeName,
          path: AutomationWorkFlowRecruitmentWidget.routePath,
          builder: (context, params) => AutomationWorkFlowRecruitmentWidget(),
        ),
        FFRoute(
          name: ComponentShiftPolicy2Widget.routeName,
          path: ComponentShiftPolicy2Widget.routePath,
          builder: (context, params) => ComponentShiftPolicy2Widget(),
        ),
        FFRoute(
          name: CheckinPolicyWidget.routeName,
          path: CheckinPolicyWidget.routePath,
          builder: (context, params) => CheckinPolicyWidget(),
        ),
        FFRoute(
          name: CompanyDashboardWidget.routeName,
          path: CompanyDashboardWidget.routePath,
          builder: (context, params) => CompanyDashboardWidget(),
        ),
        FFRoute(
          name: PayGroupWidget.routeName,
          path: PayGroupWidget.routePath,
          builder: (context, params) => PayGroupWidget(),
        ),
        FFRoute(
          name: AttendanceCompanyDashboardWidget.routeName,
          path: AttendanceCompanyDashboardWidget.routePath,
          builder: (context, params) => AttendanceCompanyDashboardWidget(),
        ),
        FFRoute(
          name: HolidayPolicyConfigurationWidget.routeName,
          path: HolidayPolicyConfigurationWidget.routePath,
          builder: (context, params) => HolidayPolicyConfigurationWidget(),
        ),
        FFRoute(
          name: PayrollMonthSelectionWidget.routeName,
          path: PayrollMonthSelectionWidget.routePath,
          builder: (context, params) => PayrollMonthSelectionWidget(),
        ),
        FFRoute(
          name: PayrollCompanyDashboardWidget.routeName,
          path: PayrollCompanyDashboardWidget.routePath,
          builder: (context, params) => PayrollCompanyDashboardWidget(),
        ),
        FFRoute(
          name: PayrollEmplloyeeDirectoryWidget.routeName,
          path: PayrollEmplloyeeDirectoryWidget.routePath,
          builder: (context, params) => PayrollEmplloyeeDirectoryWidget(
            companyName: params.getParam(
              'companyName',
              ParamType.String,
            ),
            corpId: params.getParam(
              'corpId',
              ParamType.String,
            ),
            empPhotoYN: params.getParam(
              'empPhotoYN',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: PayrollEmployeeSalaryStructureWidget.routeName,
          path: PayrollEmployeeSalaryStructureWidget.routePath,
          builder: (context, params) => PayrollEmployeeSalaryStructureWidget(
            monthlyGross: params.getParam(
              'monthlyGross',
              ParamType.double,
            ),
            annualGross: params.getParam(
              'annualGross',
              ParamType.double,
            ),
            monthlyDeductions: params.getParam(
              'monthlyDeductions',
              ParamType.double,
            ),
            annualDeductions: params.getParam(
              'annualDeductions',
              ParamType.double,
            ),
            monthlyAllowances: params.getParam(
              'monthlyAllowances',
              ParamType.double,
            ),
            annualAllowances: params.getParam(
              'annualAllowances',
              ParamType.double,
            ),
            netTakeHomeMonthly: params.getParam(
              'netTakeHomeMonthly',
              ParamType.double,
            ),
            netTakeHomeAnnual: params.getParam(
              'netTakeHomeAnnual',
              ParamType.double,
            ),
            status: params.getParam(
              'status',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ShiftMappingWidget.routeName,
          path: ShiftMappingWidget.routePath,
          builder: (context, params) => ShiftMappingWidget(),
        ),
        FFRoute(
          name: LeaveRequestsWidget.routeName,
          path: LeaveRequestsWidget.routePath,
          builder: (context, params) => LeaveRequestsWidget(),
        ),
        FFRoute(
          name: AttendanceManagementWidget.routeName,
          path: AttendanceManagementWidget.routePath,
          builder: (context, params) => AttendanceManagementWidget(),
        ),
        FFRoute(
          name: AttendanceReportWidget.routeName,
          path: AttendanceReportWidget.routePath,
          builder: (context, params) => AttendanceReportWidget(),
        ),
        FFRoute(
          name: EmployeeListTst1Widget.routeName,
          path: EmployeeListTst1Widget.routePath,
          builder: (context, params) => EmployeeListTst1Widget(),
        ),
        FFRoute(
          name: ProfessionalTaxWidget.routeName,
          path: ProfessionalTaxWidget.routePath,
          builder: (context, params) => ProfessionalTaxWidget(),
        ),
        FFRoute(
          name: FileManagerWidget.routeName,
          path: FileManagerWidget.routePath,
          builder: (context, params) => FileManagerWidget(),
        ),
        FFRoute(
          name: FileManagerEmployeeListMobileWidget.routeName,
          path: FileManagerEmployeeListMobileWidget.routePath,
          builder: (context, params) => FileManagerEmployeeListMobileWidget(),
        ),
        FFRoute(
          name: FileManagerEmployeeListWidget.routeName,
          path: FileManagerEmployeeListWidget.routePath,
          builder: (context, params) => FileManagerEmployeeListWidget(
            fmsCompanyName: params.getParam(
              'fmsCompanyName',
              ParamType.String,
            ),
            fmsTotalEmployeesOfCompany: params.getParam(
              'fmsTotalEmployeesOfCompany',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: FileManagementEMployeeFolderWidget.routeName,
          path: FileManagementEMployeeFolderWidget.routePath,
          builder: (context, params) => FileManagementEMployeeFolderWidget(
            fmsEmployeeName: params.getParam(
              'fmsEmployeeName',
              ParamType.String,
            ),
            fmsCompanyName: params.getParam(
              'fmsCompanyName',
              ParamType.String,
            ),
            fmsEmpCode: params.getParam(
              'fmsEmpCode',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: FileManagerEmpDocumentsListWidget.routeName,
          path: FileManagerEmpDocumentsListWidget.routePath,
          builder: (context, params) => FileManagerEmpDocumentsListWidget(
            fileCategory: params.getParam(
              'fileCategory',
              ParamType.String,
            ),
            fmsEmployeeName: params.getParam(
              'fmsEmployeeName',
              ParamType.String,
            ),
            fmsEmpCode: params.getParam(
              'fmsEmpCode',
              ParamType.String,
            ),
            fmsCompanyName: params.getParam(
              'fmsCompanyName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: MyAttendanceWidget.routeName,
          path: MyAttendanceWidget.routePath,
          builder: (context, params) => MyAttendanceWidget(),
        ),
        FFRoute(
          name: MySalarySlipWidget.routeName,
          path: MySalarySlipWidget.routePath,
          builder: (context, params) => MySalarySlipWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
