import '../../core/constants/api_constants.dart';
import '../../core/services/api_service.dart';
import '../models/notification_model.dart';

class NotificationRepository {
  final ApiService _apiService;

  NotificationRepository(this._apiService);

  Future<Map<String, dynamic>> getNotifications({
    String? type,
    String? category,
    String? language,
    int skip = 0,
    int take = 10,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.dealerNotificationList,
        data: {
          'type': type,
          'category': category,
          'language': language,
          'skip': skip,
          'take': take,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data['success'] == true) {
          final notificationData = data['data'];
          final notificationsList = notificationData['notification_data'] ?? [];
          
          final notifications = (notificationsList as List)
              .map((json) => NotificationModel.fromJson(json))
              .toList();

          return {
            'success': true,
            'notifications': notifications,
            'total': notifications.length,
            'userData': {
              'name': notificationData['name'],
              'email': notificationData['email'],
              'profile_image': notificationData['profile_image'],
            },
          };
        }
      }

      return {
        'success': false,
        'message': 'Failed to fetch notifications',
        'notifications': <NotificationModel>[],
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
        'notifications': <NotificationModel>[],
      };
    }
  }
}
