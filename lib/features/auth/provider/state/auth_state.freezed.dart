// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AuthInitialState value)?  initial,TResult Function( _AuthLoadingState value)?  loading,TResult Function( _AuthLoginSuccessState value)?  login,TResult Function( _AuthRemoteLoginSuccessState value)?  remoteLoginSuccess,TResult Function( _AuthRemoteRegisterSuccessState value)?  remoteRegisterSuccess,TResult Function( _AuthRegisterSuccessState value)?  register,TResult Function( _AuthUsersSuccessState value)?  users,TResult Function( _AuthErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthInitialState() when initial != null:
return initial(_that);case _AuthLoadingState() when loading != null:
return loading(_that);case _AuthLoginSuccessState() when login != null:
return login(_that);case _AuthRemoteLoginSuccessState() when remoteLoginSuccess != null:
return remoteLoginSuccess(_that);case _AuthRemoteRegisterSuccessState() when remoteRegisterSuccess != null:
return remoteRegisterSuccess(_that);case _AuthRegisterSuccessState() when register != null:
return register(_that);case _AuthUsersSuccessState() when users != null:
return users(_that);case _AuthErrorState() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AuthInitialState value)  initial,required TResult Function( _AuthLoadingState value)  loading,required TResult Function( _AuthLoginSuccessState value)  login,required TResult Function( _AuthRemoteLoginSuccessState value)  remoteLoginSuccess,required TResult Function( _AuthRemoteRegisterSuccessState value)  remoteRegisterSuccess,required TResult Function( _AuthRegisterSuccessState value)  register,required TResult Function( _AuthUsersSuccessState value)  users,required TResult Function( _AuthErrorState value)  error,}){
final _that = this;
switch (_that) {
case _AuthInitialState():
return initial(_that);case _AuthLoadingState():
return loading(_that);case _AuthLoginSuccessState():
return login(_that);case _AuthRemoteLoginSuccessState():
return remoteLoginSuccess(_that);case _AuthRemoteRegisterSuccessState():
return remoteRegisterSuccess(_that);case _AuthRegisterSuccessState():
return register(_that);case _AuthUsersSuccessState():
return users(_that);case _AuthErrorState():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AuthInitialState value)?  initial,TResult? Function( _AuthLoadingState value)?  loading,TResult? Function( _AuthLoginSuccessState value)?  login,TResult? Function( _AuthRemoteLoginSuccessState value)?  remoteLoginSuccess,TResult? Function( _AuthRemoteRegisterSuccessState value)?  remoteRegisterSuccess,TResult? Function( _AuthRegisterSuccessState value)?  register,TResult? Function( _AuthUsersSuccessState value)?  users,TResult? Function( _AuthErrorState value)?  error,}){
final _that = this;
switch (_that) {
case _AuthInitialState() when initial != null:
return initial(_that);case _AuthLoadingState() when loading != null:
return loading(_that);case _AuthLoginSuccessState() when login != null:
return login(_that);case _AuthRemoteLoginSuccessState() when remoteLoginSuccess != null:
return remoteLoginSuccess(_that);case _AuthRemoteRegisterSuccessState() when remoteRegisterSuccess != null:
return remoteRegisterSuccess(_that);case _AuthRegisterSuccessState() when register != null:
return register(_that);case _AuthUsersSuccessState() when users != null:
return users(_that);case _AuthErrorState() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( User user)?  login,TResult Function( AuthResponse response)?  remoteLoginSuccess,TResult Function( AuthResponse response)?  remoteRegisterSuccess,TResult Function( int userId)?  register,TResult Function( List<User> users)?  users,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthInitialState() when initial != null:
return initial();case _AuthLoadingState() when loading != null:
return loading();case _AuthLoginSuccessState() when login != null:
return login(_that.user);case _AuthRemoteLoginSuccessState() when remoteLoginSuccess != null:
return remoteLoginSuccess(_that.response);case _AuthRemoteRegisterSuccessState() when remoteRegisterSuccess != null:
return remoteRegisterSuccess(_that.response);case _AuthRegisterSuccessState() when register != null:
return register(_that.userId);case _AuthUsersSuccessState() when users != null:
return users(_that.users);case _AuthErrorState() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( User user)  login,required TResult Function( AuthResponse response)  remoteLoginSuccess,required TResult Function( AuthResponse response)  remoteRegisterSuccess,required TResult Function( int userId)  register,required TResult Function( List<User> users)  users,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _AuthInitialState():
return initial();case _AuthLoadingState():
return loading();case _AuthLoginSuccessState():
return login(_that.user);case _AuthRemoteLoginSuccessState():
return remoteLoginSuccess(_that.response);case _AuthRemoteRegisterSuccessState():
return remoteRegisterSuccess(_that.response);case _AuthRegisterSuccessState():
return register(_that.userId);case _AuthUsersSuccessState():
return users(_that.users);case _AuthErrorState():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( User user)?  login,TResult? Function( AuthResponse response)?  remoteLoginSuccess,TResult? Function( AuthResponse response)?  remoteRegisterSuccess,TResult? Function( int userId)?  register,TResult? Function( List<User> users)?  users,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _AuthInitialState() when initial != null:
return initial();case _AuthLoadingState() when loading != null:
return loading();case _AuthLoginSuccessState() when login != null:
return login(_that.user);case _AuthRemoteLoginSuccessState() when remoteLoginSuccess != null:
return remoteLoginSuccess(_that.response);case _AuthRemoteRegisterSuccessState() when remoteRegisterSuccess != null:
return remoteRegisterSuccess(_that.response);case _AuthRegisterSuccessState() when register != null:
return register(_that.userId);case _AuthUsersSuccessState() when users != null:
return users(_that.users);case _AuthErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AuthInitialState implements AuthState {
  const _AuthInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.initial()';
}


}




/// @nodoc


class _AuthLoadingState implements AuthState {
  const _AuthLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.loading()';
}


}




/// @nodoc


class _AuthLoginSuccessState implements AuthState {
  const _AuthLoginSuccessState({required this.user});
  

 final  User user;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthLoginSuccessStateCopyWith<_AuthLoginSuccessState> get copyWith => __$AuthLoginSuccessStateCopyWithImpl<_AuthLoginSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLoginSuccessState&&const DeepCollectionEquality().equals(other.user, user));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(user));

@override
String toString() {
  return 'AuthState.login(user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthLoginSuccessStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthLoginSuccessStateCopyWith(_AuthLoginSuccessState value, $Res Function(_AuthLoginSuccessState) _then) = __$AuthLoginSuccessStateCopyWithImpl;
@useResult
$Res call({
 User user
});




}
/// @nodoc
class __$AuthLoginSuccessStateCopyWithImpl<$Res>
    implements _$AuthLoginSuccessStateCopyWith<$Res> {
  __$AuthLoginSuccessStateCopyWithImpl(this._self, this._then);

  final _AuthLoginSuccessState _self;
  final $Res Function(_AuthLoginSuccessState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = freezed,}) {
  return _then(_AuthLoginSuccessState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,
  ));
}


}

/// @nodoc


class _AuthRemoteLoginSuccessState implements AuthState {
  const _AuthRemoteLoginSuccessState({required this.response});
  

 final  AuthResponse response;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRemoteLoginSuccessStateCopyWith<_AuthRemoteLoginSuccessState> get copyWith => __$AuthRemoteLoginSuccessStateCopyWithImpl<_AuthRemoteLoginSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRemoteLoginSuccessState&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'AuthState.remoteLoginSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class _$AuthRemoteLoginSuccessStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthRemoteLoginSuccessStateCopyWith(_AuthRemoteLoginSuccessState value, $Res Function(_AuthRemoteLoginSuccessState) _then) = __$AuthRemoteLoginSuccessStateCopyWithImpl;
@useResult
$Res call({
 AuthResponse response
});




}
/// @nodoc
class __$AuthRemoteLoginSuccessStateCopyWithImpl<$Res>
    implements _$AuthRemoteLoginSuccessStateCopyWith<$Res> {
  __$AuthRemoteLoginSuccessStateCopyWithImpl(this._self, this._then);

  final _AuthRemoteLoginSuccessState _self;
  final $Res Function(_AuthRemoteLoginSuccessState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(_AuthRemoteLoginSuccessState(
response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AuthResponse,
  ));
}


}

/// @nodoc


class _AuthRemoteRegisterSuccessState implements AuthState {
  const _AuthRemoteRegisterSuccessState({required this.response});
  

 final  AuthResponse response;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRemoteRegisterSuccessStateCopyWith<_AuthRemoteRegisterSuccessState> get copyWith => __$AuthRemoteRegisterSuccessStateCopyWithImpl<_AuthRemoteRegisterSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRemoteRegisterSuccessState&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'AuthState.remoteRegisterSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class _$AuthRemoteRegisterSuccessStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthRemoteRegisterSuccessStateCopyWith(_AuthRemoteRegisterSuccessState value, $Res Function(_AuthRemoteRegisterSuccessState) _then) = __$AuthRemoteRegisterSuccessStateCopyWithImpl;
@useResult
$Res call({
 AuthResponse response
});




}
/// @nodoc
class __$AuthRemoteRegisterSuccessStateCopyWithImpl<$Res>
    implements _$AuthRemoteRegisterSuccessStateCopyWith<$Res> {
  __$AuthRemoteRegisterSuccessStateCopyWithImpl(this._self, this._then);

  final _AuthRemoteRegisterSuccessState _self;
  final $Res Function(_AuthRemoteRegisterSuccessState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(_AuthRemoteRegisterSuccessState(
response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AuthResponse,
  ));
}


}

/// @nodoc


class _AuthRegisterSuccessState implements AuthState {
  const _AuthRegisterSuccessState({required this.userId});
  

 final  int userId;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterSuccessStateCopyWith<_AuthRegisterSuccessState> get copyWith => __$AuthRegisterSuccessStateCopyWithImpl<_AuthRegisterSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegisterSuccessState&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'AuthState.register(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterSuccessStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthRegisterSuccessStateCopyWith(_AuthRegisterSuccessState value, $Res Function(_AuthRegisterSuccessState) _then) = __$AuthRegisterSuccessStateCopyWithImpl;
@useResult
$Res call({
 int userId
});




}
/// @nodoc
class __$AuthRegisterSuccessStateCopyWithImpl<$Res>
    implements _$AuthRegisterSuccessStateCopyWith<$Res> {
  __$AuthRegisterSuccessStateCopyWithImpl(this._self, this._then);

  final _AuthRegisterSuccessState _self;
  final $Res Function(_AuthRegisterSuccessState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_AuthRegisterSuccessState(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _AuthUsersSuccessState implements AuthState {
  const _AuthUsersSuccessState({required final  List<User> users}): _users = users;
  

 final  List<User> _users;
 List<User> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}


/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUsersSuccessStateCopyWith<_AuthUsersSuccessState> get copyWith => __$AuthUsersSuccessStateCopyWithImpl<_AuthUsersSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUsersSuccessState&&const DeepCollectionEquality().equals(other._users, _users));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_users));

@override
String toString() {
  return 'AuthState.users(users: $users)';
}


}

/// @nodoc
abstract mixin class _$AuthUsersSuccessStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthUsersSuccessStateCopyWith(_AuthUsersSuccessState value, $Res Function(_AuthUsersSuccessState) _then) = __$AuthUsersSuccessStateCopyWithImpl;
@useResult
$Res call({
 List<User> users
});




}
/// @nodoc
class __$AuthUsersSuccessStateCopyWithImpl<$Res>
    implements _$AuthUsersSuccessStateCopyWith<$Res> {
  __$AuthUsersSuccessStateCopyWithImpl(this._self, this._then);

  final _AuthUsersSuccessState _self;
  final $Res Function(_AuthUsersSuccessState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? users = null,}) {
  return _then(_AuthUsersSuccessState(
users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<User>,
  ));
}


}

/// @nodoc


class _AuthErrorState implements AuthState {
  const _AuthErrorState({required this.message});
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthErrorStateCopyWith<_AuthErrorState> get copyWith => __$AuthErrorStateCopyWithImpl<_AuthErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AuthErrorStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthErrorStateCopyWith(_AuthErrorState value, $Res Function(_AuthErrorState) _then) = __$AuthErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AuthErrorStateCopyWithImpl<$Res>
    implements _$AuthErrorStateCopyWith<$Res> {
  __$AuthErrorStateCopyWithImpl(this._self, this._then);

  final _AuthErrorState _self;
  final $Res Function(_AuthErrorState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AuthErrorState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
