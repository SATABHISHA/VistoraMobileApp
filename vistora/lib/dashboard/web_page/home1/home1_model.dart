import '/backend/api_requests/api_calls.dart';
import '/common_components/error_message_component/error_message_component_widget.dart';
import '/components/component_text_no_data_widget.dart';
import '/dashboard/dashboard_common_components/component_attendance_tracker/component_attendance_tracker_widget.dart';
import '/dashboard/dashboard_common_components/component_leave_request_confirmation/component_leave_request_confirmation_widget.dart';
import '/dashboard/dashboard_common_components/component_leave_request_dialog/component_leave_request_dialog_widget.dart';
import '/dashboard/dashboard_common_components/component_reject_retuen_request_dialouge_box/component_reject_retuen_request_dialouge_box_widget.dart';
import '/dashboard/dashboard_common_components/informational_message/informational_message_widget.dart';
import '/dashboard/dashboard_common_components/profile/profile_widget.dart';
import '/dashboard/web_page/component_comments_list/component_comments_list_widget.dart';
import '/dashboard/web_page/component_news_feed_post/component_news_feed_post_widget.dart';
import '/dashboard/web_page/component_news_feed_post_comment/component_news_feed_post_comment_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/nav_bar_components/bottom_navbar_web_component/bottom_navbar_web_component_widget.dart';
import '/settings_components/component_logout_alert/component_logout_alert_widget.dart';
import '/web_components/circular_components_with_att_leave_open_positions/circular_components_with_att_leave_open_positions_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'home1_widget.dart' show Home1Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';

class Home1Model extends FlutterFlowModel<Home1Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for CircularComponentsWithAttLeaveOpenPositions component.
  late CircularComponentsWithAttLeaveOpenPositionsModel
      circularComponentsWithAttLeaveOpenPositionsModel1;
  // Stores action output result for [Backend Call - API (GeneratePublicUid)] action in Button widget.
  ApiCallResponse? publicUidResult;
  // Stores action output result for [Backend Call - API (CheckIfAttendanceExists)] action in Button widget.
  ApiCallResponse? attendanceCheckResult;
  // Stores action output result for [Backend Call - API (AttendanceCheck)] action in Button widget.
  ApiCallResponse? apiResultb40;
  // Stores action output result for [Backend Call - API (FetchTodayAttendance)] action in Button widget.
  ApiCallResponse? apiResultFetchTodayAttendance;
  // State field(s) for ListViewLeaveRequest widget.

  PagingController<ApiPagingParams, dynamic>?
      listViewLeaveRequestPagingController;
  Function(ApiPagingParams nextPageMarker)? listViewLeaveRequestApiCall;

  // State field(s) for ListViewLeave widget.

  PagingController<ApiPagingParams, dynamic>? listViewLeavePagingController;
  Function(ApiPagingParams nextPageMarker)? listViewLeaveApiCall;

  // Model for CircularComponentsWithAttLeaveOpenPositions component.
  late CircularComponentsWithAttLeaveOpenPositionsModel
      circularComponentsWithAttLeaveOpenPositionsModel2;
  // State field(s) for ListViewNewsFeed widget.

  PagingController<ApiPagingParams, dynamic>? listViewNewsFeedPagingController;
  Function(ApiPagingParams nextPageMarker)? listViewNewsFeedApiCall;

  // Model for BottomNavbarWebComponent component.
  late BottomNavbarWebComponentModel bottomNavbarWebComponentModel;

  @override
  void initState(BuildContext context) {
    circularComponentsWithAttLeaveOpenPositionsModel1 = createModel(
        context, () => CircularComponentsWithAttLeaveOpenPositionsModel());
    circularComponentsWithAttLeaveOpenPositionsModel2 = createModel(
        context, () => CircularComponentsWithAttLeaveOpenPositionsModel());
    bottomNavbarWebComponentModel =
        createModel(context, () => BottomNavbarWebComponentModel());
  }

  @override
  void dispose() {
    circularComponentsWithAttLeaveOpenPositionsModel1.dispose();
    listViewLeaveRequestPagingController?.dispose();
    listViewLeavePagingController?.dispose();
    circularComponentsWithAttLeaveOpenPositionsModel2.dispose();
    listViewNewsFeedPagingController?.dispose();
    bottomNavbarWebComponentModel.dispose();
  }

  /// Additional helper methods.
  Future waitForOnePageForListViewLeaveRequest({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewLeaveRequestPagingController?.nextPageKey?.nextPageNumber ??
                  0) >
              0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForOnePageForListViewLeave({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewLeavePagingController?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic> setListViewLeaveRequestController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewLeaveRequestApiCall = apiCall;
    return listViewLeaveRequestPagingController ??=
        _createListViewLeaveRequestController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic>
      _createListViewLeaveRequestController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller
      ..addPageRequestListener(
          listViewLeaveRequestFetchLeaveRequestsByFilteringPage);
  }

  void listViewLeaveRequestFetchLeaveRequestsByFilteringPage(
          ApiPagingParams nextPageMarker) =>
      listViewLeaveRequestApiCall!(nextPageMarker)
          .then((listViewLeaveRequestFetchLeaveRequestsByFilteringResponse) {
        final pageItems =
            (VistoraApiGroup.fetchLeaveRequestsByFilteringCall.dataData(
                      listViewLeaveRequestFetchLeaveRequestsByFilteringResponse
                          .jsonBody,
                    )! ??
                    [])
                .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewLeaveRequestPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse:
                      listViewLeaveRequestFetchLeaveRequestsByFilteringResponse,
                )
              : null,
        );
      });

  PagingController<ApiPagingParams, dynamic> setListViewLeaveController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewLeaveApiCall = apiCall;
    return listViewLeavePagingController ??=
        _createListViewLeaveController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewLeaveController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewLeaveFetchLeaveTodayPage);
  }

  void listViewLeaveFetchLeaveTodayPage(ApiPagingParams nextPageMarker) =>
      listViewLeaveApiCall!(nextPageMarker)
          .then((listViewLeaveFetchLeaveTodayResponse) {
        final pageItems = (VistoraApiGroup.fetchLeaveTodayCall.dataData(
                  listViewLeaveFetchLeaveTodayResponse.jsonBody,
                )! ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewLeavePagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewLeaveFetchLeaveTodayResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForListViewNewsFeed({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewNewsFeedPagingController?.nextPageKey?.nextPageNumber ?? 0) >
              0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic> setListViewNewsFeedController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewNewsFeedApiCall = apiCall;
    return listViewNewsFeedPagingController ??=
        _createListViewNewsFeedController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewNewsFeedController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewNewsFeedGetNewsFeedPage);
  }

  void listViewNewsFeedGetNewsFeedPage(ApiPagingParams nextPageMarker) =>
      listViewNewsFeedApiCall!(nextPageMarker)
          .then((listViewNewsFeedGetNewsFeedResponse) {
        final pageItems = (VistoraEmployeeApiGroup.getNewsFeedCall.data(
                  listViewNewsFeedGetNewsFeedResponse.jsonBody,
                )! ??
                [])
            .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewNewsFeedPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewNewsFeedGetNewsFeedResponse,
                )
              : null,
        );
      });
}
