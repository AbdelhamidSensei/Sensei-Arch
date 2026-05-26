// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'policies_list_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PoliciesListUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<Policy> get items => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of PoliciesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PoliciesListUiStateCopyWith<PoliciesListUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PoliciesListUiStateCopyWith<$Res> {
  factory $PoliciesListUiStateCopyWith(
    PoliciesListUiState value,
    $Res Function(PoliciesListUiState) then,
  ) = _$PoliciesListUiStateCopyWithImpl<$Res, PoliciesListUiState>;
  @useResult
  $Res call({bool isLoading, List<Policy> items, String? errorMessage});
}

/// @nodoc
class _$PoliciesListUiStateCopyWithImpl<$Res, $Val extends PoliciesListUiState>
    implements $PoliciesListUiStateCopyWith<$Res> {
  _$PoliciesListUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PoliciesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? items = null,
    Object? errorMessage = freezed,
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
                      as List<Policy>,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PoliciesListUiStateImplCopyWith<$Res>
    implements $PoliciesListUiStateCopyWith<$Res> {
  factory _$$PoliciesListUiStateImplCopyWith(
    _$PoliciesListUiStateImpl value,
    $Res Function(_$PoliciesListUiStateImpl) then,
  ) = __$$PoliciesListUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, List<Policy> items, String? errorMessage});
}

/// @nodoc
class __$$PoliciesListUiStateImplCopyWithImpl<$Res>
    extends _$PoliciesListUiStateCopyWithImpl<$Res, _$PoliciesListUiStateImpl>
    implements _$$PoliciesListUiStateImplCopyWith<$Res> {
  __$$PoliciesListUiStateImplCopyWithImpl(
    _$PoliciesListUiStateImpl _value,
    $Res Function(_$PoliciesListUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PoliciesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? items = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$PoliciesListUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Policy>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PoliciesListUiStateImpl implements _PoliciesListUiState {
  const _$PoliciesListUiStateImpl({
    this.isLoading = false,
    final List<Policy> items = const <Policy>[],
    this.errorMessage,
  }) : _items = items;

  @override
  @JsonKey()
  final bool isLoading;
  final List<Policy> _items;
  @override
  @JsonKey()
  List<Policy> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'PoliciesListUiState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PoliciesListUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    const DeepCollectionEquality().hash(_items),
    errorMessage,
  );

  /// Create a copy of PoliciesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PoliciesListUiStateImplCopyWith<_$PoliciesListUiStateImpl> get copyWith =>
      __$$PoliciesListUiStateImplCopyWithImpl<_$PoliciesListUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _PoliciesListUiState implements PoliciesListUiState {
  const factory _PoliciesListUiState({
    final bool isLoading,
    final List<Policy> items,
    final String? errorMessage,
  }) = _$PoliciesListUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<Policy> get items;
  @override
  String? get errorMessage;

  /// Create a copy of PoliciesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PoliciesListUiStateImplCopyWith<_$PoliciesListUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
