import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/notification_model.dart';
import '../../data/repositories/notification_repository.dart';

// Events
abstract class NotificationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationFetchRequested extends NotificationEvent {
  final String? type;
  final String? category;
  final String? language;
  final int skip;
  final int take;

  NotificationFetchRequested({
    this.type,
    this.category,
    this.language,
    this.skip = 0,
    this.take = 10,
  });

  @override
  List<Object?> get props => [type, category, language, skip, take];
}

class NotificationLoadMore extends NotificationEvent {}

class NotificationRefresh extends NotificationEvent {}

// States
abstract class NotificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<NotificationModel> notifications;
  final bool hasMore;
  final int currentPage;

  NotificationLoaded({
    required this.notifications,
    this.hasMore = true,
    this.currentPage = 0,
  });

  NotificationLoaded copyWith({
    List<NotificationModel>? notifications,
    bool? hasMore,
    int? currentPage,
  }) {
    return NotificationLoaded(
      notifications: notifications ?? this.notifications,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [notifications, hasMore, currentPage];
}

class NotificationLoadingMore extends NotificationState {
  final List<NotificationModel> notifications;

  NotificationLoadingMore({required this.notifications});

  @override
  List<Object?> get props => [notifications];
}

class NotificationError extends NotificationState {
  final String message;

  NotificationError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository _notificationRepository;
  String? _currentType;
  String? _currentCategory;
  String? _currentLanguage;

  NotificationBloc(this._notificationRepository) : super(NotificationInitial()) {
    on<NotificationFetchRequested>(_onFetchRequested);
    on<NotificationLoadMore>(_onLoadMore);
    on<NotificationRefresh>(_onRefresh);
  }

  Future<void> _onFetchRequested(
    NotificationFetchRequested event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());
    
    _currentType = event.type;
    _currentCategory = event.category;
    _currentLanguage = event.language;

    try {
      final result = await _notificationRepository.getNotifications(
        type: event.type,
        category: event.category,
        language: event.language,
        skip: event.skip,
        take: event.take,
      );

      if (result['success'] == true) {
        final notifications = result['notifications'] as List<NotificationModel>;
        emit(NotificationLoaded(
          notifications: notifications,
          hasMore: notifications.length >= event.take,
          currentPage: 0,
        ));
      } else {
        emit(NotificationError(message: result['message'] ?? 'Failed to load'));
      }
    } catch (e) {
      emit(NotificationError(message: e.toString()));
    }
  }

  Future<void> _onLoadMore(
    NotificationLoadMore event,
    Emitter<NotificationState> emit,
  ) async {
    if (state is NotificationLoaded) {
      final currentState = state as NotificationLoaded;
      
      if (!currentState.hasMore) return;

      emit(NotificationLoadingMore(notifications: currentState.notifications));

      try {
        final nextPage = currentState.currentPage + 1;
        final result = await _notificationRepository.getNotifications(
          type: _currentType,
          category: _currentCategory,
          language: _currentLanguage,
          skip: nextPage * 10,
          take: 10,
        );

        if (result['success'] == true) {
          final newNotifications = result['notifications'] as List<NotificationModel>;
          final allNotifications = [...currentState.notifications, ...newNotifications];
          
          emit(NotificationLoaded(
            notifications: allNotifications,
            hasMore: newNotifications.length >= 10,
            currentPage: nextPage,
          ));
        }
      } catch (e) {
        emit(currentState);
      }
    }
  }

  Future<void> _onRefresh(
    NotificationRefresh event,
    Emitter<NotificationState> emit,
  ) async {
    add(NotificationFetchRequested(
      type: _currentType,
      category: _currentCategory,
      language: _currentLanguage,
    ));
  }
}
