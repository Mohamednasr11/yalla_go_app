import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'datasource/notifications_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';

class NotificationsRepo {
  NotificationsRepo(this._dataSource);

  final NotificationsDataSource _dataSource;

  // Stream for Real-time Notifications
  Stream<List<NotificationsModel>> getNotificationsStream() {
    return _dataSource.getNotificationsStream();
  }

  // Get All Notifications
  Future<ApiResult<List<NotificationsModel>>> getAllNotifications() async {
    try {
      final notifications = await _dataSource.getAllNotifications();
      return ApiResult.success(notifications);
    } on Exception catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  // Create or Update and Send Notification
  Future<ApiResult<String>> createAndSendNotification({
    required NotificationsModel notificationModel,
  }) async {
    try {
      final id = await _dataSource.createNotification(
        notificationModel: notificationModel,
      );

      return ApiResult.success(id);
    } on Exception catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  // Update Notification
  Future<ApiResult<void>> updateNotification({
    required String id,
    required String title,
    required String body,
  }) async {
    try {
      await _dataSource.updateNotification(
        id: id,
        title: title,
        body: body,
      );
      return const ApiResult.success(null);
    } on Exception catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<ApiResult<void>> resendNotification({
    required String id,
  }) async {
    try {
      await _dataSource.refreshNotificationTimestamp(id);
      return const ApiResult.success(null);
    } on Exception catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  // Delete Notification
  Future<ApiResult<void>> deleteNotification(String id) async {
    try {
      await _dataSource.deleteNotification(id);
      return const ApiResult.success(null);
    } on Exception catch (e) {
      return ApiResult.failure(e.toString());
    }
  }
}
