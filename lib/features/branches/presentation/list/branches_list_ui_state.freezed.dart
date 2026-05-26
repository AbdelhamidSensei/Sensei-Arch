// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branches_list_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$BranchesListUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<Branch> get items => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of BranchesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BranchesListUiStateCopyWith<BranchesListUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchesListUiStateCopyWith<$Res> {
  factory $BranchesListUiStateCopyWith(
    BranchesListUiState value,
    $Res Function(BranchesListUiState) then,
  ) = _$BranchesListUiStateCopyWithImpl<$Res, BranchesListUiState>;
  @useResult
  $Res call({bool isLoading, List<Branch> items, String? errorMessage});
}

/// @nodoc
class _$BranchesListUiStateCopyWithImpl<$Res, $Val extends BranchesListUiState>
    implements $BranchesListUiStateCopyWith<$Res> {
  _$BranchesListUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BranchesListUiState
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
                      as List<Branch>,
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
abstract class _$$BranchesListUiStateImplCopyWith<$Res>
    implements $BranchesListUiStateCopyWith<$Res> {
  factory _$$BranchesListUiStateImplCopyWith(
    _$BranchesListUiStateImpl value,
    $Res Function(_$BranchesListUiStateImpl) then,
  ) = __$$BranchesListUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, List<Branch> items, String? errorMessage});
}

/// @nodoc
class __$$BranchesListUiStateImplCopyWithImpl<$Res>
    extends _$BranchesListUiStateCopyWithImpl<$Res, _$BranchesListUiStateImpl>
    implements _$$BranchesListUiStateImplCopyWith<$Res> {
  __$$BranchesListUiStateImplCopyWithImpl(
    _$BranchesListUiStateImpl _value,
    $Res Function(_$BranchesListUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BranchesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? items = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$BranchesListUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Branch>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$BranchesListUiStateImpl implements _BranchesListUiState {
  const _$BranchesListUiStateImpl({
    this.isLoading = false,
    final List<Branch> items = const <Branch>[],
    this.errorMessage,
  }) : _items = items;

  @override
  @JsonKey()
  final bool isLoading;
  final List<Branch> _items;
  @override
  @JsonKey()
  List<Branch> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'BranchesListUiState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BranchesListUiStateImpl &&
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

  /// Create a copy of BranchesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BranchesListUiStateImplCopyWith<_$BranchesListUiStateImpl> get copyWith =>
      __$$BranchesListUiStateImplCopyWithImpl<_$BranchesListUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _BranchesListUiState implements BranchesListUiState {
  const factory _BranchesListUiState({
    final bool isLoading,
    final List<Branch> items,
    final String? errorMessage,
  }) = _$BranchesListUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<Branch> get items;
  @override
  String? get errorMessage;

  /// Create a copy of BranchesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BranchesListUiStateImplCopyWith<_$BranchesListUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
