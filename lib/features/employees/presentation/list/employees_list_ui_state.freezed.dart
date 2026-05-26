// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employees_list_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$EmployeesListUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<Employee> get employees => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;

  /// Create a copy of EmployeesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeesListUiStateCopyWith<EmployeesListUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeesListUiStateCopyWith<$Res> {
  factory $EmployeesListUiStateCopyWith(
    EmployeesListUiState value,
    $Res Function(EmployeesListUiState) then,
  ) = _$EmployeesListUiStateCopyWithImpl<$Res, EmployeesListUiState>;
  @useResult
  $Res call({
    bool isLoading,
    List<Employee> employees,
    String? errorMessage,
    String searchQuery,
  });
}

/// @nodoc
class _$EmployeesListUiStateCopyWithImpl<
  $Res,
  $Val extends EmployeesListUiState
>
    implements $EmployeesListUiStateCopyWith<$Res> {
  _$EmployeesListUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? employees = null,
    Object? errorMessage = freezed,
    Object? searchQuery = null,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            employees: null == employees
                ? _value.employees
                : employees // ignore: cast_nullable_to_non_nullable
                      as List<Employee>,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            searchQuery: null == searchQuery
                ? _value.searchQuery
                : searchQuery // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeesListUiStateImplCopyWith<$Res>
    implements $EmployeesListUiStateCopyWith<$Res> {
  factory _$$EmployeesListUiStateImplCopyWith(
    _$EmployeesListUiStateImpl value,
    $Res Function(_$EmployeesListUiStateImpl) then,
  ) = __$$EmployeesListUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    List<Employee> employees,
    String? errorMessage,
    String searchQuery,
  });
}

/// @nodoc
class __$$EmployeesListUiStateImplCopyWithImpl<$Res>
    extends _$EmployeesListUiStateCopyWithImpl<$Res, _$EmployeesListUiStateImpl>
    implements _$$EmployeesListUiStateImplCopyWith<$Res> {
  __$$EmployeesListUiStateImplCopyWithImpl(
    _$EmployeesListUiStateImpl _value,
    $Res Function(_$EmployeesListUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? employees = null,
    Object? errorMessage = freezed,
    Object? searchQuery = null,
  }) {
    return _then(
      _$EmployeesListUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        employees: null == employees
            ? _value._employees
            : employees // ignore: cast_nullable_to_non_nullable
                  as List<Employee>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        searchQuery: null == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$EmployeesListUiStateImpl implements _EmployeesListUiState {
  const _$EmployeesListUiStateImpl({
    this.isLoading = false,
    final List<Employee> employees = const <Employee>[],
    this.errorMessage,
    this.searchQuery = '',
  }) : _employees = employees;

  @override
  @JsonKey()
  final bool isLoading;
  final List<Employee> _employees;
  @override
  @JsonKey()
  List<Employee> get employees {
    if (_employees is EqualUnmodifiableListView) return _employees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_employees);
  }

  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final String searchQuery;

  @override
  String toString() {
    return 'EmployeesListUiState(isLoading: $isLoading, employees: $employees, errorMessage: $errorMessage, searchQuery: $searchQuery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeesListUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(
              other._employees,
              _employees,
            ) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    const DeepCollectionEquality().hash(_employees),
    errorMessage,
    searchQuery,
  );

  /// Create a copy of EmployeesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeesListUiStateImplCopyWith<_$EmployeesListUiStateImpl>
  get copyWith =>
      __$$EmployeesListUiStateImplCopyWithImpl<_$EmployeesListUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _EmployeesListUiState implements EmployeesListUiState {
  const factory _EmployeesListUiState({
    final bool isLoading,
    final List<Employee> employees,
    final String? errorMessage,
    final String searchQuery,
  }) = _$EmployeesListUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<Employee> get employees;
  @override
  String? get errorMessage;
  @override
  String get searchQuery;

  /// Create a copy of EmployeesListUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeesListUiStateImplCopyWith<_$EmployeesListUiStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
