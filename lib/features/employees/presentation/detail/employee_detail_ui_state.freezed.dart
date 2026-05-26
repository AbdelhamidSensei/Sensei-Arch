// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_detail_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$EmployeeDetailUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  Employee? get employee => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeDetailUiStateCopyWith<EmployeeDetailUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeDetailUiStateCopyWith<$Res> {
  factory $EmployeeDetailUiStateCopyWith(
    EmployeeDetailUiState value,
    $Res Function(EmployeeDetailUiState) then,
  ) = _$EmployeeDetailUiStateCopyWithImpl<$Res, EmployeeDetailUiState>;
  @useResult
  $Res call({bool isLoading, Employee? employee, String? errorMessage});

  $EmployeeCopyWith<$Res>? get employee;
}

/// @nodoc
class _$EmployeeDetailUiStateCopyWithImpl<
  $Res,
  $Val extends EmployeeDetailUiState
>
    implements $EmployeeDetailUiStateCopyWith<$Res> {
  _$EmployeeDetailUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? employee = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            employee: freezed == employee
                ? _value.employee
                : employee // ignore: cast_nullable_to_non_nullable
                      as Employee?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EmployeeCopyWith<$Res>? get employee {
    if (_value.employee == null) {
      return null;
    }

    return $EmployeeCopyWith<$Res>(_value.employee!, (value) {
      return _then(_value.copyWith(employee: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeeDetailUiStateImplCopyWith<$Res>
    implements $EmployeeDetailUiStateCopyWith<$Res> {
  factory _$$EmployeeDetailUiStateImplCopyWith(
    _$EmployeeDetailUiStateImpl value,
    $Res Function(_$EmployeeDetailUiStateImpl) then,
  ) = __$$EmployeeDetailUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, Employee? employee, String? errorMessage});

  @override
  $EmployeeCopyWith<$Res>? get employee;
}

/// @nodoc
class __$$EmployeeDetailUiStateImplCopyWithImpl<$Res>
    extends
        _$EmployeeDetailUiStateCopyWithImpl<$Res, _$EmployeeDetailUiStateImpl>
    implements _$$EmployeeDetailUiStateImplCopyWith<$Res> {
  __$$EmployeeDetailUiStateImplCopyWithImpl(
    _$EmployeeDetailUiStateImpl _value,
    $Res Function(_$EmployeeDetailUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? employee = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$EmployeeDetailUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        employee: freezed == employee
            ? _value.employee
            : employee // ignore: cast_nullable_to_non_nullable
                  as Employee?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$EmployeeDetailUiStateImpl implements _EmployeeDetailUiState {
  const _$EmployeeDetailUiStateImpl({
    this.isLoading = false,
    this.employee,
    this.errorMessage,
  });

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final Employee? employee;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'EmployeeDetailUiState(isLoading: $isLoading, employee: $employee, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeDetailUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.employee, employee) ||
                other.employee == employee) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, employee, errorMessage);

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeDetailUiStateImplCopyWith<_$EmployeeDetailUiStateImpl>
  get copyWith =>
      __$$EmployeeDetailUiStateImplCopyWithImpl<_$EmployeeDetailUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _EmployeeDetailUiState implements EmployeeDetailUiState {
  const factory _EmployeeDetailUiState({
    final bool isLoading,
    final Employee? employee,
    final String? errorMessage,
  }) = _$EmployeeDetailUiStateImpl;

  @override
  bool get isLoading;
  @override
  Employee? get employee;
  @override
  String? get errorMessage;

  /// Create a copy of EmployeeDetailUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeDetailUiStateImplCopyWith<_$EmployeeDetailUiStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
