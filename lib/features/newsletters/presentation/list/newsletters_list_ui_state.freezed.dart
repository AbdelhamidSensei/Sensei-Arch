// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'newsletters_list_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$NewslettersListUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<Newsletter> get items => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  bool get isRefreshing => throw _privateConstructorUsedError;

  /// Create a copy of NewslettersListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NewslettersListUiStateCopyWith<NewslettersListUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewslettersListUiStateCopyWith<$Res> {
  factory $NewslettersListUiStateCopyWith(
    NewslettersListUiState value,
    $Res Function(NewslettersListUiState) then,
  ) = _$NewslettersListUiStateCopyWithImpl<$Res, NewslettersListUiState>;
  @useResult
  $Res call({
    bool isLoading,
    List<Newsletter> items,
    String? errorMessage,
    bool isRefreshing,
  });
}

/// @nodoc
class _$NewslettersListUiStateCopyWithImpl<
  $Res,
  $Val extends NewslettersListUiState
>
    implements $NewslettersListUiStateCopyWith<$Res> {
  _$NewslettersListUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NewslettersListUiState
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
                      as List<Newsletter>,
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
abstract class _$$NewslettersListUiStateImplCopyWith<$Res>
    implements $NewslettersListUiStateCopyWith<$Res> {
  factory _$$NewslettersListUiStateImplCopyWith(
    _$NewslettersListUiStateImpl value,
    $Res Function(_$NewslettersListUiStateImpl) then,
  ) = __$$NewslettersListUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    List<Newsletter> items,
    String? errorMessage,
    bool isRefreshing,
  });
}

/// @nodoc
class __$$NewslettersListUiStateImplCopyWithImpl<$Res>
    extends
        _$NewslettersListUiStateCopyWithImpl<$Res, _$NewslettersListUiStateImpl>
    implements _$$NewslettersListUiStateImplCopyWith<$Res> {
  __$$NewslettersListUiStateImplCopyWithImpl(
    _$NewslettersListUiStateImpl _value,
    $Res Function(_$NewslettersListUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NewslettersListUiState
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
      _$NewslettersListUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Newsletter>,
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

class _$NewslettersListUiStateImpl implements _NewslettersListUiState {
  const _$NewslettersListUiStateImpl({
    this.isLoading = false,
    final List<Newsletter> items = const <Newsletter>[],
    this.errorMessage,
    this.isRefreshing = false,
  }) : _items = items;

  @override
  @JsonKey()
  final bool isLoading;
  final List<Newsletter> _items;
  @override
  @JsonKey()
  List<Newsletter> get items {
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
    return 'NewslettersListUiState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage, isRefreshing: $isRefreshing)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewslettersListUiStateImpl &&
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

  /// Create a copy of NewslettersListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NewslettersListUiStateImplCopyWith<_$NewslettersListUiStateImpl>
  get copyWith =>
      __$$NewslettersListUiStateImplCopyWithImpl<_$NewslettersListUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _NewslettersListUiState implements NewslettersListUiState {
  const factory _NewslettersListUiState({
    final bool isLoading,
    final List<Newsletter> items,
    final String? errorMessage,
    final bool isRefreshing,
  }) = _$NewslettersListUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<Newsletter> get items;
  @override
  String? get errorMessage;
  @override
  bool get isRefreshing;

  /// Create a copy of NewslettersListUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NewslettersListUiStateImplCopyWith<_$NewslettersListUiStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
