import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';

class NotificationsDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get All Notifications Stream (Real-time)
  Stream<List<NotificationsModel>> getNotificationsStream() {
    return _firestore
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          debugPrint(
            '--- Firestore Snapshots received: '
            '${snapshot.docs.length} docs ---',
          );
          return snapshot.docs.map((doc) {
            final data = doc.data();
            debugPrint('--- Doc Data: $data ---');
            return NotificationsModel.fromJson(data).copyWith(id: doc.id);
          }).toList();
        });
  }

  // Get All Notifications (One-time fetch)
  Future<List<NotificationsModel>> getAllNotifications() async {
    try {
      final QuerySnapshot notifications = await _firestore
          .collection('notifications')
          .orderBy('createdAt', descending: true)
          .get();

      return notifications.docs.map((doc) {
        final data = doc.data()! as Map<String, dynamic>;
        return NotificationsModel.fromJson(data).copyWith(id: doc.id);
      }).toList();
    } on Exception catch (e) {
      throw Exception('Error fetching notifications: $e');
    }
  }

  // Get Single Notification by ID (Fresh from Firestore)
  Future<NotificationsModel> getNotificationById(String id) async {
    try {
      final doc = await _firestore.collection('notifications').doc(id).get();
      final data = doc.data()!;
      return NotificationsModel.fromJson(data).copyWith(id: doc.id);
    } on Exception catch (e) {
      throw Exception('Error fetching notification by id: $e');
    }
  }

  // Add Notification
  Future<String> createNotification({
    required NotificationsModel notificationModel,
  }) async {
    try {
      final docRef = await _firestore.collection('notifications').add({
        'title': notificationModel.title,
        'body': notificationModel.body,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return docRef.id;
    } on Exception catch (e) {
      throw Exception('Error adding notification: $e');
    }
  }

  // Update Notification (Full Update)
  Future<void> updateNotification({
    required String id,
    required String title,
    required String body,
  }) async {
    try {
      await _firestore.collection('notifications').doc(id).update({
        'title': title,
        'body': body,
        'createdAt': FieldValue.serverTimestamp(),
        // Update timestamp to bring it to top
      });
    } on Exception catch (e) {
      throw Exception('Error updating notification: $e');
    }
  }

  // Resend Notification (Just refresh timestamp)
  Future<void> refreshNotificationTimestamp(String id) async {
    try {
      await _firestore.collection('notifications').doc(id).update({
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      throw Exception('Error refreshing notification timestamp: $e');
    }
  }

  // Delete Notification
  Future<void> deleteNotification(String id) async {
    try {
      await _firestore.collection('notifications').doc(id).delete();
    } on Exception catch (e) {
      throw Exception('Error deleting notification: $e');
    }
  }
}
