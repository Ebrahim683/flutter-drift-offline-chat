// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_room.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatRoom {

@JsonKey(name: 'roomId', readValue: _readRoomId) String get roomId;@JsonKey(name: 'roomName') String? get roomName;@JsonKey(name: 'isGroup') bool get isGroup;@JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) DateTime? get roomCreatedAt;@JsonKey(name: 'lastMessageId') String? get lastMessageId;@JsonKey(name: 'lastMessageContent') String? get lastMessageContent;@JsonKey(name: 'lastMessageSenderId') String? get lastMessageSenderId;@JsonKey(name: 'lastMessageSenderName') String? get lastMessageSenderName;@JsonKey(name: 'lastMessageCreatedAt') DateTime? get lastMessageCreatedAt;@JsonKey(name: 'otherMembers') List<ChatMember> get otherMembers;
/// Create a copy of ChatRoom
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatRoomCopyWith<ChatRoom> get copyWith => _$ChatRoomCopyWithImpl<ChatRoom>(this as ChatRoom, _$identity);

  /// Serializes this ChatRoom to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRoom&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.isGroup, isGroup) || other.isGroup == isGroup)&&(identical(other.roomCreatedAt, roomCreatedAt) || other.roomCreatedAt == roomCreatedAt)&&(identical(other.lastMessageId, lastMessageId) || other.lastMessageId == lastMessageId)&&(identical(other.lastMessageContent, lastMessageContent) || other.lastMessageContent == lastMessageContent)&&(identical(other.lastMessageSenderId, lastMessageSenderId) || other.lastMessageSenderId == lastMessageSenderId)&&(identical(other.lastMessageSenderName, lastMessageSenderName) || other.lastMessageSenderName == lastMessageSenderName)&&(identical(other.lastMessageCreatedAt, lastMessageCreatedAt) || other.lastMessageCreatedAt == lastMessageCreatedAt)&&const DeepCollectionEquality().equals(other.otherMembers, otherMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roomId,roomName,isGroup,roomCreatedAt,lastMessageId,lastMessageContent,lastMessageSenderId,lastMessageSenderName,lastMessageCreatedAt,const DeepCollectionEquality().hash(otherMembers));

@override
String toString() {
  return 'ChatRoom(roomId: $roomId, roomName: $roomName, isGroup: $isGroup, roomCreatedAt: $roomCreatedAt, lastMessageId: $lastMessageId, lastMessageContent: $lastMessageContent, lastMessageSenderId: $lastMessageSenderId, lastMessageSenderName: $lastMessageSenderName, lastMessageCreatedAt: $lastMessageCreatedAt, otherMembers: $otherMembers)';
}


}

/// @nodoc
abstract mixin class $ChatRoomCopyWith<$Res>  {
  factory $ChatRoomCopyWith(ChatRoom value, $Res Function(ChatRoom) _then) = _$ChatRoomCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'roomId', readValue: _readRoomId) String roomId,@JsonKey(name: 'roomName') String? roomName,@JsonKey(name: 'isGroup') bool isGroup,@JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) DateTime? roomCreatedAt,@JsonKey(name: 'lastMessageId') String? lastMessageId,@JsonKey(name: 'lastMessageContent') String? lastMessageContent,@JsonKey(name: 'lastMessageSenderId') String? lastMessageSenderId,@JsonKey(name: 'lastMessageSenderName') String? lastMessageSenderName,@JsonKey(name: 'lastMessageCreatedAt') DateTime? lastMessageCreatedAt,@JsonKey(name: 'otherMembers') List<ChatMember> otherMembers
});




}
/// @nodoc
class _$ChatRoomCopyWithImpl<$Res>
    implements $ChatRoomCopyWith<$Res> {
  _$ChatRoomCopyWithImpl(this._self, this._then);

  final ChatRoom _self;
  final $Res Function(ChatRoom) _then;

/// Create a copy of ChatRoom
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roomId = null,Object? roomName = freezed,Object? isGroup = null,Object? roomCreatedAt = freezed,Object? lastMessageId = freezed,Object? lastMessageContent = freezed,Object? lastMessageSenderId = freezed,Object? lastMessageSenderName = freezed,Object? lastMessageCreatedAt = freezed,Object? otherMembers = null,}) {
  return _then(_self.copyWith(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: freezed == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String?,isGroup: null == isGroup ? _self.isGroup : isGroup // ignore: cast_nullable_to_non_nullable
as bool,roomCreatedAt: freezed == roomCreatedAt ? _self.roomCreatedAt : roomCreatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessageId: freezed == lastMessageId ? _self.lastMessageId : lastMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContent: freezed == lastMessageContent ? _self.lastMessageContent : lastMessageContent // ignore: cast_nullable_to_non_nullable
as String?,lastMessageSenderId: freezed == lastMessageSenderId ? _self.lastMessageSenderId : lastMessageSenderId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageSenderName: freezed == lastMessageSenderName ? _self.lastMessageSenderName : lastMessageSenderName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageCreatedAt: freezed == lastMessageCreatedAt ? _self.lastMessageCreatedAt : lastMessageCreatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,otherMembers: null == otherMembers ? _self.otherMembers : otherMembers // ignore: cast_nullable_to_non_nullable
as List<ChatMember>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatRoom].
extension ChatRoomPatterns on ChatRoom {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatRoom value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatRoom() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatRoom value)  $default,){
final _that = this;
switch (_that) {
case _ChatRoom():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatRoom value)?  $default,){
final _that = this;
switch (_that) {
case _ChatRoom() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'roomId', readValue: _readRoomId)  String roomId, @JsonKey(name: 'roomName')  String? roomName, @JsonKey(name: 'isGroup')  bool isGroup, @JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt)  DateTime? roomCreatedAt, @JsonKey(name: 'lastMessageId')  String? lastMessageId, @JsonKey(name: 'lastMessageContent')  String? lastMessageContent, @JsonKey(name: 'lastMessageSenderId')  String? lastMessageSenderId, @JsonKey(name: 'lastMessageSenderName')  String? lastMessageSenderName, @JsonKey(name: 'lastMessageCreatedAt')  DateTime? lastMessageCreatedAt, @JsonKey(name: 'otherMembers')  List<ChatMember> otherMembers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatRoom() when $default != null:
return $default(_that.roomId,_that.roomName,_that.isGroup,_that.roomCreatedAt,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageSenderId,_that.lastMessageSenderName,_that.lastMessageCreatedAt,_that.otherMembers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'roomId', readValue: _readRoomId)  String roomId, @JsonKey(name: 'roomName')  String? roomName, @JsonKey(name: 'isGroup')  bool isGroup, @JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt)  DateTime? roomCreatedAt, @JsonKey(name: 'lastMessageId')  String? lastMessageId, @JsonKey(name: 'lastMessageContent')  String? lastMessageContent, @JsonKey(name: 'lastMessageSenderId')  String? lastMessageSenderId, @JsonKey(name: 'lastMessageSenderName')  String? lastMessageSenderName, @JsonKey(name: 'lastMessageCreatedAt')  DateTime? lastMessageCreatedAt, @JsonKey(name: 'otherMembers')  List<ChatMember> otherMembers)  $default,) {final _that = this;
switch (_that) {
case _ChatRoom():
return $default(_that.roomId,_that.roomName,_that.isGroup,_that.roomCreatedAt,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageSenderId,_that.lastMessageSenderName,_that.lastMessageCreatedAt,_that.otherMembers);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'roomId', readValue: _readRoomId)  String roomId, @JsonKey(name: 'roomName')  String? roomName, @JsonKey(name: 'isGroup')  bool isGroup, @JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt)  DateTime? roomCreatedAt, @JsonKey(name: 'lastMessageId')  String? lastMessageId, @JsonKey(name: 'lastMessageContent')  String? lastMessageContent, @JsonKey(name: 'lastMessageSenderId')  String? lastMessageSenderId, @JsonKey(name: 'lastMessageSenderName')  String? lastMessageSenderName, @JsonKey(name: 'lastMessageCreatedAt')  DateTime? lastMessageCreatedAt, @JsonKey(name: 'otherMembers')  List<ChatMember> otherMembers)?  $default,) {final _that = this;
switch (_that) {
case _ChatRoom() when $default != null:
return $default(_that.roomId,_that.roomName,_that.isGroup,_that.roomCreatedAt,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageSenderId,_that.lastMessageSenderName,_that.lastMessageCreatedAt,_that.otherMembers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatRoom implements ChatRoom {
  const _ChatRoom({@JsonKey(name: 'roomId', readValue: _readRoomId) required this.roomId, @JsonKey(name: 'roomName') this.roomName, @JsonKey(name: 'isGroup') this.isGroup = false, @JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) this.roomCreatedAt, @JsonKey(name: 'lastMessageId') this.lastMessageId, @JsonKey(name: 'lastMessageContent') this.lastMessageContent, @JsonKey(name: 'lastMessageSenderId') this.lastMessageSenderId, @JsonKey(name: 'lastMessageSenderName') this.lastMessageSenderName, @JsonKey(name: 'lastMessageCreatedAt') this.lastMessageCreatedAt, @JsonKey(name: 'otherMembers') final  List<ChatMember> otherMembers = const []}): _otherMembers = otherMembers;
  factory _ChatRoom.fromJson(Map<String, dynamic> json) => _$ChatRoomFromJson(json);

@override@JsonKey(name: 'roomId', readValue: _readRoomId) final  String roomId;
@override@JsonKey(name: 'roomName') final  String? roomName;
@override@JsonKey(name: 'isGroup') final  bool isGroup;
@override@JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) final  DateTime? roomCreatedAt;
@override@JsonKey(name: 'lastMessageId') final  String? lastMessageId;
@override@JsonKey(name: 'lastMessageContent') final  String? lastMessageContent;
@override@JsonKey(name: 'lastMessageSenderId') final  String? lastMessageSenderId;
@override@JsonKey(name: 'lastMessageSenderName') final  String? lastMessageSenderName;
@override@JsonKey(name: 'lastMessageCreatedAt') final  DateTime? lastMessageCreatedAt;
 final  List<ChatMember> _otherMembers;
@override@JsonKey(name: 'otherMembers') List<ChatMember> get otherMembers {
  if (_otherMembers is EqualUnmodifiableListView) return _otherMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otherMembers);
}


/// Create a copy of ChatRoom
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatRoomCopyWith<_ChatRoom> get copyWith => __$ChatRoomCopyWithImpl<_ChatRoom>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatRoomToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatRoom&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.isGroup, isGroup) || other.isGroup == isGroup)&&(identical(other.roomCreatedAt, roomCreatedAt) || other.roomCreatedAt == roomCreatedAt)&&(identical(other.lastMessageId, lastMessageId) || other.lastMessageId == lastMessageId)&&(identical(other.lastMessageContent, lastMessageContent) || other.lastMessageContent == lastMessageContent)&&(identical(other.lastMessageSenderId, lastMessageSenderId) || other.lastMessageSenderId == lastMessageSenderId)&&(identical(other.lastMessageSenderName, lastMessageSenderName) || other.lastMessageSenderName == lastMessageSenderName)&&(identical(other.lastMessageCreatedAt, lastMessageCreatedAt) || other.lastMessageCreatedAt == lastMessageCreatedAt)&&const DeepCollectionEquality().equals(other._otherMembers, _otherMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roomId,roomName,isGroup,roomCreatedAt,lastMessageId,lastMessageContent,lastMessageSenderId,lastMessageSenderName,lastMessageCreatedAt,const DeepCollectionEquality().hash(_otherMembers));

@override
String toString() {
  return 'ChatRoom(roomId: $roomId, roomName: $roomName, isGroup: $isGroup, roomCreatedAt: $roomCreatedAt, lastMessageId: $lastMessageId, lastMessageContent: $lastMessageContent, lastMessageSenderId: $lastMessageSenderId, lastMessageSenderName: $lastMessageSenderName, lastMessageCreatedAt: $lastMessageCreatedAt, otherMembers: $otherMembers)';
}


}

/// @nodoc
abstract mixin class _$ChatRoomCopyWith<$Res> implements $ChatRoomCopyWith<$Res> {
  factory _$ChatRoomCopyWith(_ChatRoom value, $Res Function(_ChatRoom) _then) = __$ChatRoomCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'roomId', readValue: _readRoomId) String roomId,@JsonKey(name: 'roomName') String? roomName,@JsonKey(name: 'isGroup') bool isGroup,@JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) DateTime? roomCreatedAt,@JsonKey(name: 'lastMessageId') String? lastMessageId,@JsonKey(name: 'lastMessageContent') String? lastMessageContent,@JsonKey(name: 'lastMessageSenderId') String? lastMessageSenderId,@JsonKey(name: 'lastMessageSenderName') String? lastMessageSenderName,@JsonKey(name: 'lastMessageCreatedAt') DateTime? lastMessageCreatedAt,@JsonKey(name: 'otherMembers') List<ChatMember> otherMembers
});




}
/// @nodoc
class __$ChatRoomCopyWithImpl<$Res>
    implements _$ChatRoomCopyWith<$Res> {
  __$ChatRoomCopyWithImpl(this._self, this._then);

  final _ChatRoom _self;
  final $Res Function(_ChatRoom) _then;

/// Create a copy of ChatRoom
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roomId = null,Object? roomName = freezed,Object? isGroup = null,Object? roomCreatedAt = freezed,Object? lastMessageId = freezed,Object? lastMessageContent = freezed,Object? lastMessageSenderId = freezed,Object? lastMessageSenderName = freezed,Object? lastMessageCreatedAt = freezed,Object? otherMembers = null,}) {
  return _then(_ChatRoom(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: freezed == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String?,isGroup: null == isGroup ? _self.isGroup : isGroup // ignore: cast_nullable_to_non_nullable
as bool,roomCreatedAt: freezed == roomCreatedAt ? _self.roomCreatedAt : roomCreatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessageId: freezed == lastMessageId ? _self.lastMessageId : lastMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContent: freezed == lastMessageContent ? _self.lastMessageContent : lastMessageContent // ignore: cast_nullable_to_non_nullable
as String?,lastMessageSenderId: freezed == lastMessageSenderId ? _self.lastMessageSenderId : lastMessageSenderId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageSenderName: freezed == lastMessageSenderName ? _self.lastMessageSenderName : lastMessageSenderName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageCreatedAt: freezed == lastMessageCreatedAt ? _self.lastMessageCreatedAt : lastMessageCreatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,otherMembers: null == otherMembers ? _self._otherMembers : otherMembers // ignore: cast_nullable_to_non_nullable
as List<ChatMember>,
  ));
}


}


/// @nodoc
mixin _$ChatMember {

@JsonKey(name: 'userId', readValue: _readUserId) String? get userId;@JsonKey(name: 'name') String? get name;@JsonKey(name: 'email') String? get email;
/// Create a copy of ChatMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMemberCopyWith<ChatMember> get copyWith => _$ChatMemberCopyWithImpl<ChatMember>(this as ChatMember, _$identity);

  /// Serializes this ChatMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMember&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,name,email);

@override
String toString() {
  return 'ChatMember(userId: $userId, name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class $ChatMemberCopyWith<$Res>  {
  factory $ChatMemberCopyWith(ChatMember value, $Res Function(ChatMember) _then) = _$ChatMemberCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'userId', readValue: _readUserId) String? userId,@JsonKey(name: 'name') String? name,@JsonKey(name: 'email') String? email
});




}
/// @nodoc
class _$ChatMemberCopyWithImpl<$Res>
    implements $ChatMemberCopyWith<$Res> {
  _$ChatMemberCopyWithImpl(this._self, this._then);

  final ChatMember _self;
  final $Res Function(ChatMember) _then;

/// Create a copy of ChatMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? name = freezed,Object? email = freezed,}) {
  return _then(_self.copyWith(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatMember].
extension ChatMemberPatterns on ChatMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMember() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMember value)  $default,){
final _that = this;
switch (_that) {
case _ChatMember():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMember value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMember() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId', readValue: _readUserId)  String? userId, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'email')  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMember() when $default != null:
return $default(_that.userId,_that.name,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId', readValue: _readUserId)  String? userId, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'email')  String? email)  $default,) {final _that = this;
switch (_that) {
case _ChatMember():
return $default(_that.userId,_that.name,_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'userId', readValue: _readUserId)  String? userId, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'email')  String? email)?  $default,) {final _that = this;
switch (_that) {
case _ChatMember() when $default != null:
return $default(_that.userId,_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatMember implements ChatMember {
  const _ChatMember({@JsonKey(name: 'userId', readValue: _readUserId) this.userId, @JsonKey(name: 'name') this.name, @JsonKey(name: 'email') this.email});
  factory _ChatMember.fromJson(Map<String, dynamic> json) => _$ChatMemberFromJson(json);

@override@JsonKey(name: 'userId', readValue: _readUserId) final  String? userId;
@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'email') final  String? email;

/// Create a copy of ChatMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMemberCopyWith<_ChatMember> get copyWith => __$ChatMemberCopyWithImpl<_ChatMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMember&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,name,email);

@override
String toString() {
  return 'ChatMember(userId: $userId, name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ChatMemberCopyWith<$Res> implements $ChatMemberCopyWith<$Res> {
  factory _$ChatMemberCopyWith(_ChatMember value, $Res Function(_ChatMember) _then) = __$ChatMemberCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'userId', readValue: _readUserId) String? userId,@JsonKey(name: 'name') String? name,@JsonKey(name: 'email') String? email
});




}
/// @nodoc
class __$ChatMemberCopyWithImpl<$Res>
    implements _$ChatMemberCopyWith<$Res> {
  __$ChatMemberCopyWithImpl(this._self, this._then);

  final _ChatMember _self;
  final $Res Function(_ChatMember) _then;

/// Create a copy of ChatMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? name = freezed,Object? email = freezed,}) {
  return _then(_ChatMember(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
