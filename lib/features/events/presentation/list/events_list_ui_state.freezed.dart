// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events_list_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$EventsListUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<Event> get items => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  bool get isRefreshing => throw _privateConstructorUsedError;

  /// Create a copy of EventsListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventsListUiStateCopyWith<EventsListUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventsListUiStateCopyWith<$Res> {
  factory $EventsListUiStateCopyWith(
    EventsListUiState value,
    $Res Function(EventsListUiState) then,
  ) = _$EventsListUiStateCopyWithImpl<$Res, EventsListUiState>;
  @useResult
  $Res call({
    bool isLoading,
    List<Event> items,
    String? errorMessage,
    bool isRefreshing,
  });
}

/// @nodoc
class _$EventsListUiStateCopyWithImpl<$Res, $Val extends EventsListUiState>
    implements $EventsListUiStateCopyWith<$Res> {
  _$EventsListUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventsListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? items = null,
    Object? errorMessage = freezed,
    Object? isRefreshing = null,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<Event>,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            isRefreshing: null == isRefreshing
                ? _value.isRefreshing
                : isRefreshing // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EventsListUiStateImplCopyWith<$Res>
    implements $EventsListUiStateCopyWith<$Res> {
  factory _$$EventsListUiStateImplCopyWith(
    _$EventsListUiStateImpl value,
    $Res Function(_$EventsListUiStateImpl) then,
  ) = __$$EventsListUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    List<Event> items,
    String? errorMessage,
    bool isRefreshing,
  });
}

/// @nodoc
class __$$EventsListUiStateImplCopyWithImpl<$Res>
    extends _$EventsListUiStateCopyWithImpl<$Res, _$EventsListUiStateImpl>
    implements _$$EventsListUiStateImplCopyWith<$Res> {
  __$$EventsListUiStateImplCopyWithImpl(
    _$EventsListUiStateImpl _value,
    $Res Function(_$EventsListUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventsListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? items = null,
    Object? errorMessage = freezed,
    Object? isRefreshing = null,
  }) {
    return _then(
      _$EventsListUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Event>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        isRefreshing: null == isRefreshing
            ? _value.isRefreshing
            : isRefreshing // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$EventsListUiStateImpl implements _EventsListUiState {
  const _$EventsListUiStateImpl({
    this.isLoading = false,
    final List<Event> items = const <Event>[],
    this.errorMessage,
    this.isRefreshing = false,
  }) : _items = items;

  @override
  @JsonKey()
  final bool isLoading;
  final List<Event> _items;
  @override
  @JsonKey()
  List<Event> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final bool isRefreshing;

  @override
  String toString() {
    return 'EventsListUiState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage, isRefreshing: $isRefreshing)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventsListUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.isRefreshing, isRefreshing) ||
                other.isRefreshing == isRefreshing));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    const DeepCollectionEquality().hash(_items),
    errorMessage,
    isRefreshing,
  );

  /// Create a copy of EventsListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventsListUiStateImplCopyWith<_$EventsListUiStateImpl> get copyWith =>
      __$$EventsListUiStateImplCopyWithImpl<_$EventsListUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _EventsListUiState implements EventsListUiState {
  const factory _EventsListUiState({
    final bool isLoading,
    final List<Event> items,
    final String? errorMessage,
    final bool isRefreshing,
  }) = _$EventsListUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<Event> get items;
  @override
  String? get errorMessage;
  @override
  bool get isRefreshing;

  /// Create a copy of EventsListUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventsListUiStateImplCopyWith<_$EventsListUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
