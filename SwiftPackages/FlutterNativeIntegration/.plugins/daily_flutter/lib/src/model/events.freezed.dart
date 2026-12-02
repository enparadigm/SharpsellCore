// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Event {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Event);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Event()';
}


}




/// Adds pattern-matching-related methods to [Event].
extension EventPatterns on Event {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CallStateUpdatedEvent value)?  callStateUpdated,TResult Function( InputsUpdatedEvent value)?  inputsUpdated,TResult Function( PublishingUpdatedEvent value)?  publishingUpdated,TResult Function( ParticipantJoinedEvent value)?  participantJoined,TResult Function( ParticipantUpdatedEvent value)?  participantUpdated,TResult Function( ParticipantLeftEvent value)?  participantLeft,TResult Function( ActiveSpeakerChangedEvent value)?  activeSpeakerChanged,TResult Function( SubscriptionsUpdatedEvent value)?  subscriptionsUpdated,TResult Function( ParticipantCountsUpdatedEvent value)?  participantCountsUpdated,TResult Function( SubscriptionsProfilesUpdatedEvent value)?  subscriptionProfilesUpdated,TResult Function( AvailableDevicesUpdatedEvent value)?  availableDevicesUpdated,TResult Function( AppMessageReceivedEvent value)?  appMessageReceived,TResult Function( RecordingStartedEvent value)?  recordingStarted,TResult Function( RecordingStoppedEvent value)?  recordingStopped,TResult Function( RecordingErrorEvent value)?  recordingError,TResult Function( LiveStreamStartedEvent value)?  liveStreamStarted,TResult Function( LiveStreamStoppedEvent value)?  liveStreamStopped,TResult Function( LiveStreamWarningEvent value)?  liveStreamWarning,TResult Function( LiveStreamErrorEvent value)?  liveStreamError,TResult Function( NetworkStatsUpdatedEvent value)?  networkStatsUpdated,TResult Function( ErrorEvent value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CallStateUpdatedEvent() when callStateUpdated != null:
return callStateUpdated(_that);case InputsUpdatedEvent() when inputsUpdated != null:
return inputsUpdated(_that);case PublishingUpdatedEvent() when publishingUpdated != null:
return publishingUpdated(_that);case ParticipantJoinedEvent() when participantJoined != null:
return participantJoined(_that);case ParticipantUpdatedEvent() when participantUpdated != null:
return participantUpdated(_that);case ParticipantLeftEvent() when participantLeft != null:
return participantLeft(_that);case ActiveSpeakerChangedEvent() when activeSpeakerChanged != null:
return activeSpeakerChanged(_that);case SubscriptionsUpdatedEvent() when subscriptionsUpdated != null:
return subscriptionsUpdated(_that);case ParticipantCountsUpdatedEvent() when participantCountsUpdated != null:
return participantCountsUpdated(_that);case SubscriptionsProfilesUpdatedEvent() when subscriptionProfilesUpdated != null:
return subscriptionProfilesUpdated(_that);case AvailableDevicesUpdatedEvent() when availableDevicesUpdated != null:
return availableDevicesUpdated(_that);case AppMessageReceivedEvent() when appMessageReceived != null:
return appMessageReceived(_that);case RecordingStartedEvent() when recordingStarted != null:
return recordingStarted(_that);case RecordingStoppedEvent() when recordingStopped != null:
return recordingStopped(_that);case RecordingErrorEvent() when recordingError != null:
return recordingError(_that);case LiveStreamStartedEvent() when liveStreamStarted != null:
return liveStreamStarted(_that);case LiveStreamStoppedEvent() when liveStreamStopped != null:
return liveStreamStopped(_that);case LiveStreamWarningEvent() when liveStreamWarning != null:
return liveStreamWarning(_that);case LiveStreamErrorEvent() when liveStreamError != null:
return liveStreamError(_that);case NetworkStatsUpdatedEvent() when networkStatsUpdated != null:
return networkStatsUpdated(_that);case ErrorEvent() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CallStateUpdatedEvent value)  callStateUpdated,required TResult Function( InputsUpdatedEvent value)  inputsUpdated,required TResult Function( PublishingUpdatedEvent value)  publishingUpdated,required TResult Function( ParticipantJoinedEvent value)  participantJoined,required TResult Function( ParticipantUpdatedEvent value)  participantUpdated,required TResult Function( ParticipantLeftEvent value)  participantLeft,required TResult Function( ActiveSpeakerChangedEvent value)  activeSpeakerChanged,required TResult Function( SubscriptionsUpdatedEvent value)  subscriptionsUpdated,required TResult Function( ParticipantCountsUpdatedEvent value)  participantCountsUpdated,required TResult Function( SubscriptionsProfilesUpdatedEvent value)  subscriptionProfilesUpdated,required TResult Function( AvailableDevicesUpdatedEvent value)  availableDevicesUpdated,required TResult Function( AppMessageReceivedEvent value)  appMessageReceived,required TResult Function( RecordingStartedEvent value)  recordingStarted,required TResult Function( RecordingStoppedEvent value)  recordingStopped,required TResult Function( RecordingErrorEvent value)  recordingError,required TResult Function( LiveStreamStartedEvent value)  liveStreamStarted,required TResult Function( LiveStreamStoppedEvent value)  liveStreamStopped,required TResult Function( LiveStreamWarningEvent value)  liveStreamWarning,required TResult Function( LiveStreamErrorEvent value)  liveStreamError,required TResult Function( NetworkStatsUpdatedEvent value)  networkStatsUpdated,required TResult Function( ErrorEvent value)  error,}){
final _that = this;
switch (_that) {
case CallStateUpdatedEvent():
return callStateUpdated(_that);case InputsUpdatedEvent():
return inputsUpdated(_that);case PublishingUpdatedEvent():
return publishingUpdated(_that);case ParticipantJoinedEvent():
return participantJoined(_that);case ParticipantUpdatedEvent():
return participantUpdated(_that);case ParticipantLeftEvent():
return participantLeft(_that);case ActiveSpeakerChangedEvent():
return activeSpeakerChanged(_that);case SubscriptionsUpdatedEvent():
return subscriptionsUpdated(_that);case ParticipantCountsUpdatedEvent():
return participantCountsUpdated(_that);case SubscriptionsProfilesUpdatedEvent():
return subscriptionProfilesUpdated(_that);case AvailableDevicesUpdatedEvent():
return availableDevicesUpdated(_that);case AppMessageReceivedEvent():
return appMessageReceived(_that);case RecordingStartedEvent():
return recordingStarted(_that);case RecordingStoppedEvent():
return recordingStopped(_that);case RecordingErrorEvent():
return recordingError(_that);case LiveStreamStartedEvent():
return liveStreamStarted(_that);case LiveStreamStoppedEvent():
return liveStreamStopped(_that);case LiveStreamWarningEvent():
return liveStreamWarning(_that);case LiveStreamErrorEvent():
return liveStreamError(_that);case NetworkStatsUpdatedEvent():
return networkStatsUpdated(_that);case ErrorEvent():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CallStateUpdatedEvent value)?  callStateUpdated,TResult? Function( InputsUpdatedEvent value)?  inputsUpdated,TResult? Function( PublishingUpdatedEvent value)?  publishingUpdated,TResult? Function( ParticipantJoinedEvent value)?  participantJoined,TResult? Function( ParticipantUpdatedEvent value)?  participantUpdated,TResult? Function( ParticipantLeftEvent value)?  participantLeft,TResult? Function( ActiveSpeakerChangedEvent value)?  activeSpeakerChanged,TResult? Function( SubscriptionsUpdatedEvent value)?  subscriptionsUpdated,TResult? Function( ParticipantCountsUpdatedEvent value)?  participantCountsUpdated,TResult? Function( SubscriptionsProfilesUpdatedEvent value)?  subscriptionProfilesUpdated,TResult? Function( AvailableDevicesUpdatedEvent value)?  availableDevicesUpdated,TResult? Function( AppMessageReceivedEvent value)?  appMessageReceived,TResult? Function( RecordingStartedEvent value)?  recordingStarted,TResult? Function( RecordingStoppedEvent value)?  recordingStopped,TResult? Function( RecordingErrorEvent value)?  recordingError,TResult? Function( LiveStreamStartedEvent value)?  liveStreamStarted,TResult? Function( LiveStreamStoppedEvent value)?  liveStreamStopped,TResult? Function( LiveStreamWarningEvent value)?  liveStreamWarning,TResult? Function( LiveStreamErrorEvent value)?  liveStreamError,TResult? Function( NetworkStatsUpdatedEvent value)?  networkStatsUpdated,TResult? Function( ErrorEvent value)?  error,}){
final _that = this;
switch (_that) {
case CallStateUpdatedEvent() when callStateUpdated != null:
return callStateUpdated(_that);case InputsUpdatedEvent() when inputsUpdated != null:
return inputsUpdated(_that);case PublishingUpdatedEvent() when publishingUpdated != null:
return publishingUpdated(_that);case ParticipantJoinedEvent() when participantJoined != null:
return participantJoined(_that);case ParticipantUpdatedEvent() when participantUpdated != null:
return participantUpdated(_that);case ParticipantLeftEvent() when participantLeft != null:
return participantLeft(_that);case ActiveSpeakerChangedEvent() when activeSpeakerChanged != null:
return activeSpeakerChanged(_that);case SubscriptionsUpdatedEvent() when subscriptionsUpdated != null:
return subscriptionsUpdated(_that);case ParticipantCountsUpdatedEvent() when participantCountsUpdated != null:
return participantCountsUpdated(_that);case SubscriptionsProfilesUpdatedEvent() when subscriptionProfilesUpdated != null:
return subscriptionProfilesUpdated(_that);case AvailableDevicesUpdatedEvent() when availableDevicesUpdated != null:
return availableDevicesUpdated(_that);case AppMessageReceivedEvent() when appMessageReceived != null:
return appMessageReceived(_that);case RecordingStartedEvent() when recordingStarted != null:
return recordingStarted(_that);case RecordingStoppedEvent() when recordingStopped != null:
return recordingStopped(_that);case RecordingErrorEvent() when recordingError != null:
return recordingError(_that);case LiveStreamStartedEvent() when liveStreamStarted != null:
return liveStreamStarted(_that);case LiveStreamStoppedEvent() when liveStreamStopped != null:
return liveStreamStopped(_that);case LiveStreamWarningEvent() when liveStreamWarning != null:
return liveStreamWarning(_that);case LiveStreamErrorEvent() when liveStreamError != null:
return liveStreamError(_that);case NetworkStatsUpdatedEvent() when networkStatsUpdated != null:
return networkStatsUpdated(_that);case ErrorEvent() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CallStateData stateData)?  callStateUpdated,TResult Function( InputSettings inputs)?  inputsUpdated,TResult Function( PublishingSettings publishing)?  publishingUpdated,TResult Function( Participant participant)?  participantJoined,TResult Function( Participant participant)?  participantUpdated,TResult Function( Participant participant)?  participantLeft,TResult Function( Participant? participant)?  activeSpeakerChanged,TResult Function( Map<ParticipantId, SubscriptionSettings> subscriptions)?  subscriptionsUpdated,TResult Function( ParticipantCounts counts)?  participantCountsUpdated,TResult Function( Map<SubscriptionProfile, MediaSubscriptionSettings> profiles)?  subscriptionProfilesUpdated,TResult Function( Devices availableDevices)?  availableDevicesUpdated,TResult Function( String data,  ParticipantId from)?  appMessageReceived,TResult Function( RecordingStatus status)?  recordingStarted,TResult Function( StreamId streamId)?  recordingStopped,TResult Function( StreamId streamId,  String message)?  recordingError,TResult Function( LiveStreamStatus status)?  liveStreamStarted,TResult Function( StreamId streamId)?  liveStreamStopped,TResult Function( StreamId streamId,  String message)?  liveStreamWarning,TResult Function( StreamId streamId,  String message)?  liveStreamError,TResult Function( NetworkStats stats)?  networkStatsUpdated,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CallStateUpdatedEvent() when callStateUpdated != null:
return callStateUpdated(_that.stateData);case InputsUpdatedEvent() when inputsUpdated != null:
return inputsUpdated(_that.inputs);case PublishingUpdatedEvent() when publishingUpdated != null:
return publishingUpdated(_that.publishing);case ParticipantJoinedEvent() when participantJoined != null:
return participantJoined(_that.participant);case ParticipantUpdatedEvent() when participantUpdated != null:
return participantUpdated(_that.participant);case ParticipantLeftEvent() when participantLeft != null:
return participantLeft(_that.participant);case ActiveSpeakerChangedEvent() when activeSpeakerChanged != null:
return activeSpeakerChanged(_that.participant);case SubscriptionsUpdatedEvent() when subscriptionsUpdated != null:
return subscriptionsUpdated(_that.subscriptions);case ParticipantCountsUpdatedEvent() when participantCountsUpdated != null:
return participantCountsUpdated(_that.counts);case SubscriptionsProfilesUpdatedEvent() when subscriptionProfilesUpdated != null:
return subscriptionProfilesUpdated(_that.profiles);case AvailableDevicesUpdatedEvent() when availableDevicesUpdated != null:
return availableDevicesUpdated(_that.availableDevices);case AppMessageReceivedEvent() when appMessageReceived != null:
return appMessageReceived(_that.data,_that.from);case RecordingStartedEvent() when recordingStarted != null:
return recordingStarted(_that.status);case RecordingStoppedEvent() when recordingStopped != null:
return recordingStopped(_that.streamId);case RecordingErrorEvent() when recordingError != null:
return recordingError(_that.streamId,_that.message);case LiveStreamStartedEvent() when liveStreamStarted != null:
return liveStreamStarted(_that.status);case LiveStreamStoppedEvent() when liveStreamStopped != null:
return liveStreamStopped(_that.streamId);case LiveStreamWarningEvent() when liveStreamWarning != null:
return liveStreamWarning(_that.streamId,_that.message);case LiveStreamErrorEvent() when liveStreamError != null:
return liveStreamError(_that.streamId,_that.message);case NetworkStatsUpdatedEvent() when networkStatsUpdated != null:
return networkStatsUpdated(_that.stats);case ErrorEvent() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CallStateData stateData)  callStateUpdated,required TResult Function( InputSettings inputs)  inputsUpdated,required TResult Function( PublishingSettings publishing)  publishingUpdated,required TResult Function( Participant participant)  participantJoined,required TResult Function( Participant participant)  participantUpdated,required TResult Function( Participant participant)  participantLeft,required TResult Function( Participant? participant)  activeSpeakerChanged,required TResult Function( Map<ParticipantId, SubscriptionSettings> subscriptions)  subscriptionsUpdated,required TResult Function( ParticipantCounts counts)  participantCountsUpdated,required TResult Function( Map<SubscriptionProfile, MediaSubscriptionSettings> profiles)  subscriptionProfilesUpdated,required TResult Function( Devices availableDevices)  availableDevicesUpdated,required TResult Function( String data,  ParticipantId from)  appMessageReceived,required TResult Function( RecordingStatus status)  recordingStarted,required TResult Function( StreamId streamId)  recordingStopped,required TResult Function( StreamId streamId,  String message)  recordingError,required TResult Function( LiveStreamStatus status)  liveStreamStarted,required TResult Function( StreamId streamId)  liveStreamStopped,required TResult Function( StreamId streamId,  String message)  liveStreamWarning,required TResult Function( StreamId streamId,  String message)  liveStreamError,required TResult Function( NetworkStats stats)  networkStatsUpdated,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case CallStateUpdatedEvent():
return callStateUpdated(_that.stateData);case InputsUpdatedEvent():
return inputsUpdated(_that.inputs);case PublishingUpdatedEvent():
return publishingUpdated(_that.publishing);case ParticipantJoinedEvent():
return participantJoined(_that.participant);case ParticipantUpdatedEvent():
return participantUpdated(_that.participant);case ParticipantLeftEvent():
return participantLeft(_that.participant);case ActiveSpeakerChangedEvent():
return activeSpeakerChanged(_that.participant);case SubscriptionsUpdatedEvent():
return subscriptionsUpdated(_that.subscriptions);case ParticipantCountsUpdatedEvent():
return participantCountsUpdated(_that.counts);case SubscriptionsProfilesUpdatedEvent():
return subscriptionProfilesUpdated(_that.profiles);case AvailableDevicesUpdatedEvent():
return availableDevicesUpdated(_that.availableDevices);case AppMessageReceivedEvent():
return appMessageReceived(_that.data,_that.from);case RecordingStartedEvent():
return recordingStarted(_that.status);case RecordingStoppedEvent():
return recordingStopped(_that.streamId);case RecordingErrorEvent():
return recordingError(_that.streamId,_that.message);case LiveStreamStartedEvent():
return liveStreamStarted(_that.status);case LiveStreamStoppedEvent():
return liveStreamStopped(_that.streamId);case LiveStreamWarningEvent():
return liveStreamWarning(_that.streamId,_that.message);case LiveStreamErrorEvent():
return liveStreamError(_that.streamId,_that.message);case NetworkStatsUpdatedEvent():
return networkStatsUpdated(_that.stats);case ErrorEvent():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CallStateData stateData)?  callStateUpdated,TResult? Function( InputSettings inputs)?  inputsUpdated,TResult? Function( PublishingSettings publishing)?  publishingUpdated,TResult? Function( Participant participant)?  participantJoined,TResult? Function( Participant participant)?  participantUpdated,TResult? Function( Participant participant)?  participantLeft,TResult? Function( Participant? participant)?  activeSpeakerChanged,TResult? Function( Map<ParticipantId, SubscriptionSettings> subscriptions)?  subscriptionsUpdated,TResult? Function( ParticipantCounts counts)?  participantCountsUpdated,TResult? Function( Map<SubscriptionProfile, MediaSubscriptionSettings> profiles)?  subscriptionProfilesUpdated,TResult? Function( Devices availableDevices)?  availableDevicesUpdated,TResult? Function( String data,  ParticipantId from)?  appMessageReceived,TResult? Function( RecordingStatus status)?  recordingStarted,TResult? Function( StreamId streamId)?  recordingStopped,TResult? Function( StreamId streamId,  String message)?  recordingError,TResult? Function( LiveStreamStatus status)?  liveStreamStarted,TResult? Function( StreamId streamId)?  liveStreamStopped,TResult? Function( StreamId streamId,  String message)?  liveStreamWarning,TResult? Function( StreamId streamId,  String message)?  liveStreamError,TResult? Function( NetworkStats stats)?  networkStatsUpdated,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case CallStateUpdatedEvent() when callStateUpdated != null:
return callStateUpdated(_that.stateData);case InputsUpdatedEvent() when inputsUpdated != null:
return inputsUpdated(_that.inputs);case PublishingUpdatedEvent() when publishingUpdated != null:
return publishingUpdated(_that.publishing);case ParticipantJoinedEvent() when participantJoined != null:
return participantJoined(_that.participant);case ParticipantUpdatedEvent() when participantUpdated != null:
return participantUpdated(_that.participant);case ParticipantLeftEvent() when participantLeft != null:
return participantLeft(_that.participant);case ActiveSpeakerChangedEvent() when activeSpeakerChanged != null:
return activeSpeakerChanged(_that.participant);case SubscriptionsUpdatedEvent() when subscriptionsUpdated != null:
return subscriptionsUpdated(_that.subscriptions);case ParticipantCountsUpdatedEvent() when participantCountsUpdated != null:
return participantCountsUpdated(_that.counts);case SubscriptionsProfilesUpdatedEvent() when subscriptionProfilesUpdated != null:
return subscriptionProfilesUpdated(_that.profiles);case AvailableDevicesUpdatedEvent() when availableDevicesUpdated != null:
return availableDevicesUpdated(_that.availableDevices);case AppMessageReceivedEvent() when appMessageReceived != null:
return appMessageReceived(_that.data,_that.from);case RecordingStartedEvent() when recordingStarted != null:
return recordingStarted(_that.status);case RecordingStoppedEvent() when recordingStopped != null:
return recordingStopped(_that.streamId);case RecordingErrorEvent() when recordingError != null:
return recordingError(_that.streamId,_that.message);case LiveStreamStartedEvent() when liveStreamStarted != null:
return liveStreamStarted(_that.status);case LiveStreamStoppedEvent() when liveStreamStopped != null:
return liveStreamStopped(_that.streamId);case LiveStreamWarningEvent() when liveStreamWarning != null:
return liveStreamWarning(_that.streamId,_that.message);case LiveStreamErrorEvent() when liveStreamError != null:
return liveStreamError(_that.streamId,_that.message);case NetworkStatsUpdatedEvent() when networkStatsUpdated != null:
return networkStatsUpdated(_that.stats);case ErrorEvent() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CallStateUpdatedEvent implements Event {
  const CallStateUpdatedEvent({required this.stateData});
  

 final  CallStateData stateData;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CallStateUpdatedEvent&&(identical(other.stateData, stateData) || other.stateData == stateData));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stateData);
}

@override
String toString() {
    return 'Event.callStateUpdated(stateData: $stateData)';
}


}




/// @nodoc


class InputsUpdatedEvent implements Event {
  const InputsUpdatedEvent({required this.inputs});
  

 final  InputSettings inputs;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InputsUpdatedEvent&&(identical(other.inputs, inputs) || other.inputs == inputs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inputs);
}

@override
String toString() {
    return 'Event.inputsUpdated(inputs: $inputs)';
}


}




/// @nodoc


class PublishingUpdatedEvent implements Event {
  const PublishingUpdatedEvent({required this.publishing});
  

 final  PublishingSettings publishing;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishingUpdatedEvent&&(identical(other.publishing, publishing) || other.publishing == publishing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,publishing);
}

@override
String toString() {
    return 'Event.publishingUpdated(publishing: $publishing)';
}


}




/// @nodoc


class ParticipantJoinedEvent implements Event {
  const ParticipantJoinedEvent({required this.participant});
  

 final  Participant participant;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantJoinedEvent&&(identical(other.participant, participant) || other.participant == participant));
}


@override
int get hashCode {
    return Object.hash(runtimeType,participant);
}

@override
String toString() {
    return 'Event.participantJoined(participant: $participant)';
}


}




/// @nodoc


class ParticipantUpdatedEvent implements Event {
  const ParticipantUpdatedEvent({required this.participant});
  

 final  Participant participant;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantUpdatedEvent&&(identical(other.participant, participant) || other.participant == participant));
}


@override
int get hashCode {
    return Object.hash(runtimeType,participant);
}

@override
String toString() {
    return 'Event.participantUpdated(participant: $participant)';
}


}




/// @nodoc


class ParticipantLeftEvent implements Event {
  const ParticipantLeftEvent({required this.participant});
  

 final  Participant participant;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantLeftEvent&&(identical(other.participant, participant) || other.participant == participant));
}


@override
int get hashCode {
    return Object.hash(runtimeType,participant);
}

@override
String toString() {
    return 'Event.participantLeft(participant: $participant)';
}


}




/// @nodoc


class ActiveSpeakerChangedEvent implements Event {
  const ActiveSpeakerChangedEvent({required this.participant});
  

 final  Participant? participant;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveSpeakerChangedEvent&&(identical(other.participant, participant) || other.participant == participant));
}


@override
int get hashCode {
    return Object.hash(runtimeType,participant);
}

@override
String toString() {
    return 'Event.activeSpeakerChanged(participant: $participant)';
}


}




/// @nodoc


class SubscriptionsUpdatedEvent implements Event {
  const SubscriptionsUpdatedEvent({required  Map<ParticipantId, SubscriptionSettings> subscriptions}): _subscriptions = subscriptions;
  

 final  Map<ParticipantId, SubscriptionSettings> _subscriptions;
 Map<ParticipantId, SubscriptionSettings> get subscriptions {
  if (_subscriptions is EqualUnmodifiableMapView) return _subscriptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_subscriptions);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionsUpdatedEvent&&const DeepCollectionEquality().equals(other.subscriptions, _subscriptions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_subscriptions));
}

@override
String toString() {
    return 'Event.subscriptionsUpdated(subscriptions: $subscriptions)';
}


}




/// @nodoc


class ParticipantCountsUpdatedEvent implements Event {
  const ParticipantCountsUpdatedEvent({required this.counts});
  

 final  ParticipantCounts counts;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantCountsUpdatedEvent&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,counts);
}

@override
String toString() {
    return 'Event.participantCountsUpdated(counts: $counts)';
}


}




/// @nodoc


class SubscriptionsProfilesUpdatedEvent implements Event {
  const SubscriptionsProfilesUpdatedEvent({required  Map<SubscriptionProfile, MediaSubscriptionSettings> profiles}): _profiles = profiles;
  

 final  Map<SubscriptionProfile, MediaSubscriptionSettings> _profiles;
 Map<SubscriptionProfile, MediaSubscriptionSettings> get profiles {
  if (_profiles is EqualUnmodifiableMapView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_profiles);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionsProfilesUpdatedEvent&&const DeepCollectionEquality().equals(other.profiles, _profiles));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_profiles));
}

@override
String toString() {
    return 'Event.subscriptionProfilesUpdated(profiles: $profiles)';
}


}




/// @nodoc


class AvailableDevicesUpdatedEvent implements Event {
  const AvailableDevicesUpdatedEvent({required this.availableDevices});
  

 final  Devices availableDevices;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailableDevicesUpdatedEvent&&(identical(other.availableDevices, availableDevices) || other.availableDevices == availableDevices));
}


@override
int get hashCode {
    return Object.hash(runtimeType,availableDevices);
}

@override
String toString() {
    return 'Event.availableDevicesUpdated(availableDevices: $availableDevices)';
}


}




/// @nodoc


class AppMessageReceivedEvent implements Event {
  const AppMessageReceivedEvent({required this.data, required this.from});
  

 final  String data;
 final  ParticipantId from;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppMessageReceivedEvent&&(identical(other.data, data) || other.data == data)&&(identical(other.from, from) || other.from == from));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data,from);
}

@override
String toString() {
    return 'Event.appMessageReceived(data: $data, from: $from)';
}


}




/// @nodoc


class RecordingStartedEvent implements Event {
  const RecordingStartedEvent({required this.status});
  

 final  RecordingStatus status;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingStartedEvent&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'Event.recordingStarted(status: $status)';
}


}




/// @nodoc


class RecordingStoppedEvent implements Event {
  const RecordingStoppedEvent({required this.streamId});
  

 final  StreamId streamId;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingStoppedEvent&&(identical(other.streamId, streamId) || other.streamId == streamId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,streamId);
}

@override
String toString() {
    return 'Event.recordingStopped(streamId: $streamId)';
}


}




/// @nodoc


class RecordingErrorEvent implements Event {
  const RecordingErrorEvent({required this.streamId, required this.message});
  

 final  StreamId streamId;
 final  String message;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingErrorEvent&&(identical(other.streamId, streamId) || other.streamId == streamId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,streamId,message);
}

@override
String toString() {
    return 'Event.recordingError(streamId: $streamId, message: $message)';
}


}




/// @nodoc


class LiveStreamStartedEvent implements Event {
  const LiveStreamStartedEvent({required this.status});
  

 final  LiveStreamStatus status;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamStartedEvent&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'Event.liveStreamStarted(status: $status)';
}


}




/// @nodoc


class LiveStreamStoppedEvent implements Event {
  const LiveStreamStoppedEvent({required this.streamId});
  

 final  StreamId streamId;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamStoppedEvent&&(identical(other.streamId, streamId) || other.streamId == streamId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,streamId);
}

@override
String toString() {
    return 'Event.liveStreamStopped(streamId: $streamId)';
}


}




/// @nodoc


class LiveStreamWarningEvent implements Event {
  const LiveStreamWarningEvent({required this.streamId, required this.message});
  

 final  StreamId streamId;
 final  String message;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamWarningEvent&&(identical(other.streamId, streamId) || other.streamId == streamId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,streamId,message);
}

@override
String toString() {
    return 'Event.liveStreamWarning(streamId: $streamId, message: $message)';
}


}




/// @nodoc


class LiveStreamErrorEvent implements Event {
  const LiveStreamErrorEvent({required this.streamId, required this.message});
  

 final  StreamId streamId;
 final  String message;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamErrorEvent&&(identical(other.streamId, streamId) || other.streamId == streamId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,streamId,message);
}

@override
String toString() {
    return 'Event.liveStreamError(streamId: $streamId, message: $message)';
}


}




/// @nodoc


class NetworkStatsUpdatedEvent implements Event {
  const NetworkStatsUpdatedEvent({required this.stats});
  

 final  NetworkStats stats;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkStatsUpdatedEvent&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stats);
}

@override
String toString() {
    return 'Event.networkStatsUpdated(stats: $stats)';
}


}




/// @nodoc


class ErrorEvent implements Event {
  const ErrorEvent({required this.message});
  

 final  String message;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorEvent&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'Event.error(message: $message)';
}


}




// dart format on
