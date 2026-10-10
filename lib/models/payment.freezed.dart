// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DakshinaPayment _$DakshinaPaymentFromJson(Map<String, dynamic> json) {
  return _DakshinaPayment.fromJson(json);
}

/// @nodoc
mixin _$DakshinaPayment {
  String get transactionId => throw _privateConstructorUsedError;
  String? get bookingId => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get userName => throw _privateConstructorUsedError;
  String? get panditId => throw _privateConstructorUsedError;
  String? get panditName => throw _privateConstructorUsedError;
  String? get serviceName => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get dateTime => throw _privateConstructorUsedError;

  /// Serializes this DakshinaPayment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DakshinaPayment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DakshinaPaymentCopyWith<DakshinaPayment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DakshinaPaymentCopyWith<$Res> {
  factory $DakshinaPaymentCopyWith(
          DakshinaPayment value, $Res Function(DakshinaPayment) then) =
      _$DakshinaPaymentCopyWithImpl<$Res, DakshinaPayment>;
  @useResult
  $Res call(
      {String transactionId,
      String? bookingId,
      String? userId,
      String? userName,
      String? panditId,
      String? panditName,
      String? serviceName,
      double amount,
      String paymentMethod,
      String status,
      DateTime dateTime});
}

/// @nodoc
class _$DakshinaPaymentCopyWithImpl<$Res, $Val extends DakshinaPayment>
    implements $DakshinaPaymentCopyWith<$Res> {
  _$DakshinaPaymentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DakshinaPayment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = null,
    Object? bookingId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? panditId = freezed,
    Object? panditName = freezed,
    Object? serviceName = freezed,
    Object? amount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? dateTime = null,
  }) {
    return _then(_value.copyWith(
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      bookingId: freezed == bookingId
          ? _value.bookingId
          : bookingId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      panditId: freezed == panditId
          ? _value.panditId
          : panditId // ignore: cast_nullable_to_non_nullable
              as String?,
      panditName: freezed == panditName
          ? _value.panditName
          : panditName // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceName: freezed == serviceName
          ? _value.serviceName
          : serviceName // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DakshinaPaymentImplCopyWith<$Res>
    implements $DakshinaPaymentCopyWith<$Res> {
  factory _$$DakshinaPaymentImplCopyWith(_$DakshinaPaymentImpl value,
          $Res Function(_$DakshinaPaymentImpl) then) =
      __$$DakshinaPaymentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String transactionId,
      String? bookingId,
      String? userId,
      String? userName,
      String? panditId,
      String? panditName,
      String? serviceName,
      double amount,
      String paymentMethod,
      String status,
      DateTime dateTime});
}

/// @nodoc
class __$$DakshinaPaymentImplCopyWithImpl<$Res>
    extends _$DakshinaPaymentCopyWithImpl<$Res, _$DakshinaPaymentImpl>
    implements _$$DakshinaPaymentImplCopyWith<$Res> {
  __$$DakshinaPaymentImplCopyWithImpl(
      _$DakshinaPaymentImpl _value, $Res Function(_$DakshinaPaymentImpl) _then)
      : super(_value, _then);

  /// Create a copy of DakshinaPayment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = null,
    Object? bookingId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? panditId = freezed,
    Object? panditName = freezed,
    Object? serviceName = freezed,
    Object? amount = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? dateTime = null,
  }) {
    return _then(_$DakshinaPaymentImpl(
      transactionId: null == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String,
      bookingId: freezed == bookingId
          ? _value.bookingId
          : bookingId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      panditId: freezed == panditId
          ? _value.panditId
          : panditId // ignore: cast_nullable_to_non_nullable
              as String?,
      panditName: freezed == panditName
          ? _value.panditName
          : panditName // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceName: freezed == serviceName
          ? _value.serviceName
          : serviceName // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DakshinaPaymentImpl extends _DakshinaPayment {
  const _$DakshinaPaymentImpl(
      {required this.transactionId,
      this.bookingId,
      this.userId,
      this.userName,
      this.panditId,
      this.panditName,
      this.serviceName,
      required this.amount,
      required this.paymentMethod,
      required this.status,
      required this.dateTime})
      : super._();

  factory _$DakshinaPaymentImpl.fromJson(Map<String, dynamic> json) =>
      _$$DakshinaPaymentImplFromJson(json);

  @override
  final String transactionId;
  @override
  final String? bookingId;
  @override
  final String? userId;
  @override
  final String? userName;
  @override
  final String? panditId;
  @override
  final String? panditName;
  @override
  final String? serviceName;
  @override
  final double amount;
  @override
  final String paymentMethod;
  @override
  final String status;
  @override
  final DateTime dateTime;

  @override
  String toString() {
    return 'DakshinaPayment(transactionId: $transactionId, bookingId: $bookingId, userId: $userId, userName: $userName, panditId: $panditId, panditName: $panditName, serviceName: $serviceName, amount: $amount, paymentMethod: $paymentMethod, status: $status, dateTime: $dateTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DakshinaPaymentImpl &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.bookingId, bookingId) ||
                other.bookingId == bookingId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.panditId, panditId) ||
                other.panditId == panditId) &&
            (identical(other.panditName, panditName) ||
                other.panditName == panditName) &&
            (identical(other.serviceName, serviceName) ||
                other.serviceName == serviceName) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.dateTime, dateTime) ||
                other.dateTime == dateTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      transactionId,
      bookingId,
      userId,
      userName,
      panditId,
      panditName,
      serviceName,
      amount,
      paymentMethod,
      status,
      dateTime);

  /// Create a copy of DakshinaPayment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DakshinaPaymentImplCopyWith<_$DakshinaPaymentImpl> get copyWith =>
      __$$DakshinaPaymentImplCopyWithImpl<_$DakshinaPaymentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DakshinaPaymentImplToJson(
      this,
    );
  }
}

abstract class _DakshinaPayment extends DakshinaPayment {
  const factory _DakshinaPayment(
      {required final String transactionId,
      final String? bookingId,
      final String? userId,
      final String? userName,
      final String? panditId,
      final String? panditName,
      final String? serviceName,
      required final double amount,
      required final String paymentMethod,
      required final String status,
      required final DateTime dateTime}) = _$DakshinaPaymentImpl;
  const _DakshinaPayment._() : super._();

  factory _DakshinaPayment.fromJson(Map<String, dynamic> json) =
      _$DakshinaPaymentImpl.fromJson;

  @override
  String get transactionId;
  @override
  String? get bookingId;
  @override
  String? get userId;
  @override
  String? get userName;
  @override
  String? get panditId;
  @override
  String? get panditName;
  @override
  String? get serviceName;
  @override
  double get amount;
  @override
  String get paymentMethod;
  @override
  String get status;
  @override
  DateTime get dateTime;

  /// Create a copy of DakshinaPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DakshinaPaymentImplCopyWith<_$DakshinaPaymentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
