// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'policy_detail_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PolicyDetailUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  Policy? get policy => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PolicyDetailUiStateCopyWith<PolicyDetailUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PolicyDetailUiStateCopyWith<$Res> {
  factory $PolicyDetailUiStateCopyWith(
    PolicyDetailUiState value,
    $Res Function(PolicyDetailUiState) then,
  ) = _$PolicyDetailUiStateCopyWithImpl<$Res, PolicyDetailUiState>;
  @useResult
  $Res call({bool isLoading, Policy? policy, String? errorMessage});

  $PolicyCopyWith<$Res>? get policy;
}

/// @nodoc
class _$PolicyDetailUiStateCopyWithImpl<$Res, $Val extends PolicyDetailUiState>
    implements $PolicyDetailUiStateCopyWith<$Res> {
  _$PolicyDetailUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? policy = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            policy: freezed == policy
                ? _value.policy
                : policy // ignore: cast_nullable_to_non_nullable
                      as Policy?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PolicyCopyWith<$Res>? get policy {
    if (_value.policy == null) {
      return null;
    }

    return $PolicyCopyWith<$Res>(_value.policy!, (value) {
      return _then(_value.copyWith(policy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PolicyDetailUiStateImplCopyWith<$Res>
    implements $PolicyDetailUiStateCopyWith<$Res> {
  factory _$$PolicyDetailUiStateImplCopyWith(
    _$PolicyDetailUiStateImpl value,
    $Res Function(_$PolicyDetailUiStateImpl) then,
  ) = __$$PolicyDetailUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, Policy? policy, String? errorMessage});

  @override
  $PolicyCopyWith<$Res>? get policy;
}

/// @nodoc
class __$$PolicyDetailUiStateImplCopyWithImpl<$Res>
    extends _$PolicyDetailUiStateCopyWithImpl<$Res, _$PolicyDetailUiStateImpl>
    implements _$$PolicyDetailUiStateImplCopyWith<$Res> {
  __$$PolicyDetailUiStateImplCopyWithImpl(
    _$PolicyDetailUiStateImpl _value,
    $Res Function(_$PolicyDetailUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? policy = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$PolicyDetailUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        policy: freezed == policy
            ? _value.policy
            : policy // ignore: cast_nullable_to_non_nullable
                  as Policy?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PolicyDetailUiStateImpl implements _PolicyDetailUiState {
  const _$PolicyDetailUiStateImpl({
    this.isLoading = false,
    this.policy,
    this.errorMessage,
  });

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final Policy? policy;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'PolicyDetailUiState(isLoading: $isLoading, policy: $policy, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PolicyDetailUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.policy, policy) || other.policy == policy) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, policy, errorMessage);

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PolicyDetailUiStateImplCopyWith<_$PolicyDetailUiStateImpl> get copyWith =>
      __$$PolicyDetailUiStateImplCopyWithImpl<_$PolicyDetailUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _PolicyDetailUiState implements PolicyDetailUiState {
  const factory _PolicyDetailUiState({
    final bool isLoading,
    final Policy? policy,
    final String? errorMessage,
  }) = _$PolicyDetailUiStateImpl;

  @override
  bool get isLoading;
  @override
  Policy? get policy;
  @override
  String? get errorMessage;

  /// Create a copy of PolicyDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PolicyDetailUiStateImplCopyWith<_$PolicyDetailUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
