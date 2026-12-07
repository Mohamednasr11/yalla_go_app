import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/notifications/push_notifications.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'repos/notifications_repo.dart';

part 'bloc.freezed.dart';

// --- Semantic Events ---
abstract class NotificationsEvent {
  const NotificationsEvent();
}

class NotifGetAll extends NotificationsEvent {
  const NotifGetAll();
}

class NotifSend extends NotificationsEvent {
  const NotifSend({required this.title, required this.body, this.id});

  final String? id;
  final String title;
  final String body;
}

class NotifDeleteLocal extends NotificationsEvent {
  const NotifDeleteLocal({required this.id});

  final String id;
}

class NotifDeleteFromFirestore extends NotificationsEvent {
  const NotifDeleteFromFirestore({required this.id});

  final String id;
}

class NotifResend extends NotificationsEvent {
  const NotifResend({required this.notification});

  final NotificationsModel notification;
}

class NotifMarkAsRead extends NotificationsEvent {
  const NotifMarkAsRead({required this.id});

  final String id;
}

class NotifMarkAsUnread extends NotificationsEvent {
  const NotifMarkAsUnread({required this.id});

  final String id;
}

class NotifTogglePin extends NotificationsEvent {
  const NotifTogglePin({required this.id});

  final String id;
}

class NotifRefresh extends NotificationsEvent {
  const NotifRefresh();
}

class NotifClearHidden extends NotificationsEvent {
  const NotifClearHidden();
}

// --- Professional States ---
@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;

  const factory NotificationsState.loading() = _Loading;

  const factory NotificationsState.success({
    required List<NotificationsModel> notificationsList,
  }) = _Success;

  const factory NotificationsState.actionSuccess({required String message}) =
      _ActionSuccess;

  const factory NotificationsState.error({required String message}) = _Error;
}

// --- Professional BLoC ---
//
// ============================================================================
// FIX LOG (راجع الشرح الكامل في المحادثة):
// 1) hidden_notifications دلوقتي بتخزن *تاريخ الإخفاء* (ISO8601 string) بدل
//    ما تخزن الـ id كقيمة. أي إشعار اتعمله resend (createdAt جديد) بعد ما
//    اتمسح محليًا هيرجع يظهر تلقائيًا، لأن المقارنة بقت بالتاريخ مش boolean.
// 2) اتشال الـ "DEVELOPMENT SYNC" hack اللي كان بيمسح hidden box كامل لو
//    userRole == admin (كان كود تجريبي متسرّب للـ production، والأدمن أصلًا
//    مش بيتفلتر فمكنش له لازمة، وكان بس بيمسح بيانات بالغلط).
// 3) اتضاف _ongoingFetch guard بسيط (من غير أي package جديد) عشان يمنع
//    تنفيذ أكتر من _fetchDataAndEmit في نفس الوقت (Race condition) لو حصل
//    وصول Push + فتح شاشة في نفس اللحظة تقريبًا.
// ============================================================================
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc(this._repo) : super(const NotificationsState.initial()) {
    debugPrint(
      '--- NotificationsBloc Created [Singleton]: '
      '${identityHashCode(this)} ---',
    );

    on<NotifGetAll>(_onGetAllNotifications);
    on<NotifRefresh>(_onRefresh);
    on<NotifSend>(_onSendNotification);
    on<NotifDeleteLocal>(_onDeleteLocal);
    on<NotifDeleteFromFirestore>(_onDeleteFromFirestore);
    on<NotifResend>(_onResendNotification);
    on<NotifMarkAsRead>(_onMarkAsRead);
    on<NotifMarkAsUnread>(_onMarkAsUnread);
    on<NotifTogglePin>(_onTogglePin);
    on<NotifClearHidden>(_onClearHidden);
  }

  final NotificationsRepo _repo;
  List<NotificationsModel> _lastRawNotifications = [];

  // Guard بسيط لمنع تداخل عمليات الـ fetch مع بعض (race condition).
  Future<void>? _ongoingFetch;

  Future<void> _onGetAllNotifications(
    NotifGetAll event,
    Emitter<NotificationsState> emit,
  ) async {
    await _fetchDataAndEmit(emit);
  }

  Future<void> _onRefresh(
    NotifRefresh event,
    Emitter<NotificationsState> emit,
  ) async {
    await _fetchDataAndEmit(emit, showLoading: false);
  }

  Future<void> _fetchDataAndEmit(
    Emitter<NotificationsState> emit, {
    bool showLoading = true,
    String? message,
  }) async {
    // لو فيه fetch شغال بالفعل، استنى يخلص الأول عشان تتفادى الـ race.
    if (_ongoingFetch != null) {
      await _ongoingFetch;
    }

    final completer = Completer<void>();
    _ongoingFetch = completer.future;

    try {
      if (showLoading) emit(const NotificationsState.loading());

      final result = await _repo.getAllNotifications();

      if (result is Success<List<NotificationsModel>>) {
        _lastRawNotifications = result.data;

        // RE-READ ROLE EVERY TIME
        final currentRole = SharedPref().getString(PrefKeys.userRole);
        final isAdmin = currentRole == 'admin';

        final hiddenBox = Hive.box<String>('hidden_notifications');
        final pinnedBox = Hive.box<String>('pinned_notifications');
        final pinnedIds = pinnedBox.values.toSet();

        List<NotificationsModel> filteredList;
        if (isAdmin) {
          // ADMIN MODE: NO FILTERING, NO SECRETS
          filteredList = List.from(_lastRawNotifications);
        } else {
          // CUSTOMER MODE: فلترة بالمقارنة بالتاريخ بدل boolean ثابت.
          filteredList = _lastRawNotifications.where((n) {
            final hiddenAtRaw = hiddenBox.get(n.id);
            if (hiddenAtRaw == null) return true; // مش متمسوح خالص

            final hiddenAt = DateTime.tryParse(hiddenAtRaw);
            if (hiddenAt == null) {
              // بيانات قديمة (قبل الفيكس) كانت بتخزن الـ id مش تاريخ.
              // نعتبرها لسه متمسوحة عشان منكسرش سلوك موجود.
              return false;
            }

            // لو الإشعار اتبعت/اتعمله resend بعد ما اتمسح -> رجّعه تلقائيًا.
            return n.createdAt.isAfter(hiddenAt);
          }).toList();
        }

        // Sort: Pinned first, then date descending
        filteredList.sort((a, b) {
          final aPinned = pinnedIds.contains(a.id);
          final bPinned = pinnedIds.contains(b.id);
          if (aPinned && !bPinned) return -1;
          if (!aPinned && bPinned) return 1;
          return b.createdAt.compareTo(a.createdAt);
        });

        debugPrint(
          '--- [${isAdmin ? "ADMIN" : "CUSTOMER"}]'
          ' Sync: Firestore=${_lastRawNotifications.length},'
          ' Visible=${filteredList.length} ---',
        );

        emit(NotificationsState.success(notificationsList: filteredList));
        if (message != null) {
          emit(NotificationsState.actionSuccess(message: message));
        }
      } else if (result is Failure<List<NotificationsModel>>) {
        emit(NotificationsState.error(message: result.errorHandler));
      }
    } finally {
      completer.complete();
      _ongoingFetch = null;
    }
  }

  Future<void> _onMarkAsRead(
    NotifMarkAsRead event,
    Emitter<NotificationsState> emit,
  ) async {
    await Hive.box<String>('unread_notifications').delete(event.id);
    await _fetchDataAndEmit(emit, showLoading: false);
  }

  Future<void> _onMarkAsUnread(
    NotifMarkAsUnread event,
    Emitter<NotificationsState> emit,
  ) async {
    await Hive.box<String>('unread_notifications').put(event.id, event.id);
    await _fetchDataAndEmit(emit, showLoading: false);
  }

  Future<void> _onTogglePin(
    NotifTogglePin event,
    Emitter<NotificationsState> emit,
  ) async {
    final pinnedBox = Hive.box<String>('pinned_notifications');
    if (pinnedBox.values.contains(event.id)) {
      final key = pinnedBox.keys.firstWhere(
        (k) => pinnedBox.get(k) == event.id,
      );
      await pinnedBox.delete(key);
    } else {
      await pinnedBox.add(event.id);
    }
    await _fetchDataAndEmit(emit, showLoading: false);
  }

  Future<void> _onResendNotification(
    NotifResend event,
    Emitter<NotificationsState> emit,
  ) async {
    final result = await _repo.resendNotification(id: event.notification.id!);
    if (result is Success<void>) {
      // مبقاش محتاجين نمسح من hidden box يدويًا هنا؛ بعد الـ resend
      // الـ createdAt بيتحدث في Firestore، والفلترة الجديدة في
      // _fetchDataAndEmit هترجّع الإشعار يظهر تلقائيًا عند كل كستمر كان
      // مسحه محليًا قبل كده (لأن createdAt الجديد > hiddenAt بتاعه).
      await _fetchDataAndEmit(
        emit,
        showLoading: false,
        message: AppKeys.notificationResentSucc,
      );
      await PushNotifications.sendTopicNotification(
        title: event.notification.title,
        body: event.notification.body,
        notificationId: event.notification.id!,
      );
    } else if (result is Failure<void>) {
      emit(NotificationsState.error(message: result.errorHandler));
    }
  }

  Future<void> _onSendNotification(
    NotifSend event,
    Emitter<NotificationsState> emit,
  ) async {
    if (event.id != null) {
      final result = await _repo.updateNotification(
        id: event.id!,
        title: event.title,
        body: event.body,
      );
      if (result is Success<void>) {
        // نفس المنطق: مش محتاجين نمسح من hidden box يدويًا، الفلترة
        // بالتاريخ هتتكفل بإظهاره تاني.
        await _fetchDataAndEmit(
          emit,
          showLoading: false,
          message: AppKeys.notificationUpdatedSucc,
        );
        await PushNotifications.sendTopicNotification(
          title: event.title,
          body: event.body,
          notificationId: event.id!,
        );
      } else if (result is Failure<void>) {
        emit(NotificationsState.error(message: result.errorHandler));
      }
    } else {
      final notification = NotificationsModel(
        title: event.title,
        body: event.body,
        createdAt: DateTime.now(),
      );
      final result = await _repo.createAndSendNotification(
        notificationModel: notification,
      );
      if (result is Success<String>) {
        await _fetchDataAndEmit(
          emit,
          showLoading: false,
          message: AppKeys.notificationSentSucc,
        );
        await PushNotifications.sendTopicNotification(
          title: event.title,
          body: event.body,
          notificationId: result.data,
        );
      } else if (result is Failure<String>) {
        emit(NotificationsState.error(message: result.errorHandler));
      }
    }
  }

  Future<void> _onDeleteLocal(
    NotifDeleteLocal event,
    Emitter<NotificationsState> emit,
  ) async {
    // بنخزن تاريخ الإخفاء بدل الـ id، عشان نقدر نقارنه بـ createdAt
    // بعد كده (لو حصل resend للإشعار ده).
    await Hive.box<String>(
      'hidden_notifications',
    ).put(event.id, DateTime.now().toIso8601String());
    await Hive.box<String>('unread_notifications').delete(event.id);
    await _fetchDataAndEmit(
      emit,
      showLoading: false,
      message: AppKeys.notificationDeletedSucc,
    );
  }

  Future<void> _onDeleteFromFirestore(
    NotifDeleteFromFirestore event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(const NotificationsState.loading());
    final result = await _repo.deleteNotification(event.id);
    if (result is Success<void>) {
      await _fetchDataAndEmit(
        emit,
        showLoading: false,
        message: AppKeys.notificationDeletedSucc,
      );
    } else if (result is Failure<void>) {
      emit(NotificationsState.error(message: result.errorHandler));
    }
  }

  Future<void> _onClearHidden(
    NotifClearHidden event,
    Emitter<NotificationsState> emit,
  ) async {
    await Hive.box<String>('hidden_notifications').clear();
    await _fetchDataAndEmit(emit);
  }
}
