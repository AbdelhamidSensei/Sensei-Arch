// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shout_out.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ShoutOut {
  int get id => throw _privateConstructorUsedError;
  String get fromName => throw _privateConstructorUsedError;
  int get toEmployeeId => throw _privateConstructorUsedError;
  String get toName => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  DateTime get sentAt => throw _privateConstructorUsedError;

  /// Create a copy of ShoutOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoutOutCopyWith<ShoutOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoutOutCopyWith<$Res> {
  factory $ShoutOutCopyWith(ShoutOut value, $Res Function(ShoutOut) then) =
      _$ShoutOutCopyWithImpl<$Res, ShoutOut>;
  @useResult
  $Res call({
    int id,
    String fromName,
    int toEmployeeId,
    String toName,
    String message,
    DateTime sentAt,
  });
}

/// @nodoc
class _$ShoutOutCopyWithImpl<$Res, $Val extends ShoutOut>
    implements $ShoutOutCopyWith<$Res> {
  _$ShoutOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoutOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromName = null,
    Object? toEmployeeId = null,
    Object? toName = null,
    Object? message = null,
    Object? sentAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            fromName: null == fromName
                ? _value.fromName
                : fromName // ignore: cast_nullable_to_non_nullable
                      as String,
            toEmployeeId: null == toEmployeeId
                ? _value.toEmployeeId
                : toEmployeeId // ignore: cast_nullable_to_non_nullable
                      as int,
            toName: null == toName
                ? _value.toName
                : toName // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            sentAt: null == sentAt
                ? _value.sentAt
                : sentAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoutOutImplCopyWith<$Res>
    implements $ShoutOutCopyWith<$Res> {
  factory _$$ShoutOutImplCopyWith(
    _$ShoutOutImpl value,
    $Res Function(_$ShoutOutImpl) then,
  ) = __$$ShoutOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String fromName,
    int toEmployeeId,
    String toName,
    String message,
    DateTime sentAt,
  });
}

/// @nodoc
class __$$ShoutOutImplCopyWithImpl<$Res>
    extends _$ShoutOutCopyWithImpl<$Res, _$ShoutOutImpl>
    implements _$$ShoutOutImplCopyWith<$Res> {
  __$$ShoutOutImplCopyWithImpl(
    _$ShoutOutImpl _value,
    $Res Function(_$ShoutOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoutOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromName = null,
    Object? toEmployeeId = null,
    Object? toName = null,
    Object? message = null,
    Object? sentAt = null,
  }) {
    return _then(
      _$ShoutOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        fromName: null == fromName
            ? _value.fromName
            : fromName // ignore: cast_nullable_to_non_nullable
                  as String,
        toEmployeeId: null == toEmployeeId
            ? _value.toEmployeeId
            : toEmployeeId // ignore: cast_nullable_to_non_nullable
                  as int,
        toName: null == toName
            ? _value.toName
            : toName // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        sentAt: null == sentAt
            ? _value.sentAt
            : sentAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$ShoutOutImpl implements _ShoutOut {
  const _$ShoutOutImpl({
    required this.id,
    required this.fromName,
    required this.toEmployeeId,
    required this.toName,
    required this.message,
    required this.sentAt,
  });

  @override
  final int id;
  @override
  final String fromName;
  @override
  final int toEmployeeId;
  @override
  final String toName;
  @override
  final String message;
  @override
  final DateTime sentAt;

  @override
  String toString() {
    return 'ShoutOut(id: $id, fromName: $fromName, toEmployeeId: $toEmployeeId, toName: $toName, message: $message, sentAt: $sentAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoutOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromName, fromName) ||
                other.fromName == fromName) &&
            (identical(other.toEmployeeId, toEmployeeId) ||
                other.toEmployeeId == toEmployeeId) &&
            (identical(other.toName, toName) || other.toName == toName) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.sentAt, sentAt) || other.sentAt == sentAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fromName,
    toEmployeeId,
    toName,
    message,
    sentAt,
  );

  /// Create a copy of ShoutOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoutOutImplCopyWith<_$ShoutOutImpl> get copyWith =>
      __$$ShoutOutImplCopyWithImpl<_$ShoutOutImpl>(this, _$identity);
}

abstract class _ShoutOut implements ShoutOut {
  const factory _ShoutOut({
    required final int id,
    required final String fromName,
    required final int toEmployeeId,
    required final String toName,
    required final String message,
    required final DateTime sentAt,
  }) = _$ShoutOutImpl;

  @override
  int get id;
  @override
  String get fromName;
  @override
  int get toEmployeeId;
  @override
  String get toName;
  @override
  String get message;
  @override
  DateTime get sentAt;

  /// Create a copy of ShoutOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoutOutImplCopyWith<_$ShoutOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
