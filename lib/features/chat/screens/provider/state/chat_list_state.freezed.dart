// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListState()';
}


}

/// @nodoc
class $ChatListStateCopyWith<$Res>  {
$ChatListStateCopyWith(ChatListState _, $Res Function(ChatListState) __);
}


/// Adds pattern-matching-related methods to [ChatListState].
extension ChatListStatePatterns on ChatListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ChatListInitialState value)?  initial,TResult Function( _ChatListLoadingState value)?  loading,TResult Function( _ChatListErrorState value)?  error,TResult Function( _ChatListSuccessState value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatListInitialState() when initial != null:
return initial(_that);case _ChatListLoadingState() when loading != null:
return loading(_that);case _ChatListErrorState() when error != null:
return error(_that);case _ChatListSuccessState() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ChatListInitialState value)  initial,required TResult Function( _ChatListLoadingState value)  loading,required TResult Function( _ChatListErrorState value)  error,required TResult Function( _ChatListSuccessState value)  success,}){
final _that = this;
switch (_that) {
case _ChatListInitialState():
return initial(_that);case _ChatListLoadingState():
return loading(_that);case _ChatListErrorState():
return error(_that);case _ChatListSuccessState():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ChatListInitialState value)?  initial,TResult? Function( _ChatListLoadingState value)?  loading,TResult? Function( _ChatListErrorState value)?  error,TResult? Function( _ChatListSuccessState value)?  success,}){
final _that = this;
switch (_that) {
case _ChatListInitialState() when initial != null:
return initial(_that);case _ChatListLoadingState() when loading != null:
return loading(_that);case _ChatListErrorState() when error != null:
return error(_that);case _ChatListSuccessState() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String? error)?  error,TResult Function( List<ChatRoom> chatRooms)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatListInitialState() when initial != null:
return initial();case _ChatListLoadingState() when loading != null:
return loading();case _ChatListErrorState() when error != null:
return error(_that.error);case _ChatListSuccessState() when success != null:
return success(_that.chatRooms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String? error)  error,required TResult Function( List<ChatRoom> chatRooms)  success,}) {final _that = this;
switch (_that) {
case _ChatListInitialState():
return initial();case _ChatListLoadingState():
return loading();case _ChatListErrorState():
return error(_that.error);case _ChatListSuccessState():
return success(_that.chatRooms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String? error)?  error,TResult? Function( List<ChatRoom> chatRooms)?  success,}) {final _that = this;
switch (_that) {
case _ChatListInitialState() when initial != null:
return initial();case _ChatListLoadingState() when loading != null:
return loading();case _ChatListErrorState() when error != null:
return error(_that.error);case _ChatListSuccessState() when success != null:
return success(_that.chatRooms);case _:
  return null;

}
}

}

/// @nodoc


class _ChatListInitialState implements ChatListState {
  const _ChatListInitialState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListState.initial()';
}


}




/// @nodoc


class _ChatListLoadingState implements ChatListState {
  const _ChatListLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListState.loading()';
}


}




/// @nodoc


class _ChatListErrorState implements ChatListState {
  const _ChatListErrorState(this.error);
  

 final  String? error;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatListErrorStateCopyWith<_ChatListErrorState> get copyWith => __$ChatListErrorStateCopyWithImpl<_ChatListErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListErrorState&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'ChatListState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ChatListErrorStateCopyWith<$Res> implements $ChatListStateCopyWith<$Res> {
  factory _$ChatListErrorStateCopyWith(_ChatListErrorState value, $Res Function(_ChatListErrorState) _then) = __$ChatListErrorStateCopyWithImpl;
@useResult
$Res call({
 String? error
});




}
/// @nodoc
class __$ChatListErrorStateCopyWithImpl<$Res>
    implements _$ChatListErrorStateCopyWith<$Res> {
  __$ChatListErrorStateCopyWithImpl(this._self, this._then);

  final _ChatListErrorState _self;
  final $Res Function(_ChatListErrorState) _then;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(_ChatListErrorState(
freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ChatListSuccessState implements ChatListState {
  const _ChatListSuccessState({final  List<ChatRoom> chatRooms = const <ChatRoom>[]}): _chatRooms = chatRooms;
  

 final  List<ChatRoom> _chatRooms;
@JsonKey() List<ChatRoom> get chatRooms {
  if (_chatRooms is EqualUnmodifiableListView) return _chatRooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chatRooms);
}


/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatListSuccessStateCopyWith<_ChatListSuccessState> get copyWith => __$ChatListSuccessStateCopyWithImpl<_ChatListSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListSuccessState&&const DeepCollectionEquality().equals(other._chatRooms, _chatRooms));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chatRooms));

@override
String toString() {
  return 'ChatListState.success(chatRooms: $chatRooms)';
}


}

/// @nodoc
abstract mixin class _$ChatListSuccessStateCopyWith<$Res> implements $ChatListStateCopyWith<$Res> {
  factory _$ChatListSuccessStateCopyWith(_ChatListSuccessState value, $Res Function(_ChatListSuccessState) _then) = __$ChatListSuccessStateCopyWithImpl;
@useResult
$Res call({
 List<ChatRoom> chatRooms
});




}
/// @nodoc
class __$ChatListSuccessStateCopyWithImpl<$Res>
    implements _$ChatListSuccessStateCopyWith<$Res> {
  __$ChatListSuccessStateCopyWithImpl(this._self, this._then);

  final _ChatListSuccessState _self;
  final $Res Function(_ChatListSuccessState) _then;

/// Create a copy of ChatListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatRooms = null,}) {
  return _then(_ChatListSuccessState(
chatRooms: null == chatRooms ? _self._chatRooms : chatRooms // ignore: cast_nullable_to_non_nullable
as List<ChatRoom>,
  ));
}


}

// dart format on
