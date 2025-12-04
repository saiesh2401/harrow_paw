// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party_event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PartyGuest _$PartyGuestFromJson(Map<String, dynamic> json) => PartyGuest(
  name: json['name'] as String,
  petName: json['petName'] as String,
  petType: json['petType'] as String,
  rsvp: json['rsvp'] as bool,
);

Map<String, dynamic> _$PartyGuestToJson(PartyGuest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'petName': instance.petName,
      'petType': instance.petType,
      'rsvp': instance.rsvp,
    };

PartyEvent _$PartyEventFromJson(Map<String, dynamic> json) => PartyEvent(
  id: json['id'] as String,
  title: json['title'] as String,
  petName: json['petName'] as String,
  theme: $enumDecode(_$PartyThemeEnumMap, json['theme']),
  date: DateTime.parse(json['date'] as String),
  time: json['time'] as String,
  venue: json['venue'] as String,
  description: json['description'] as String,
  budget: (json['budget'] as num).toInt(),
  guests: (json['guests'] as List<dynamic>)
      .map((e) => PartyGuest.fromJson(e as Map<String, dynamic>))
      .toList(),
  checklist: (json['checklist'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$PartyEventToJson(PartyEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'petName': instance.petName,
      'theme': _$PartyThemeEnumMap[instance.theme]!,
      'date': instance.date.toIso8601String(),
      'time': instance.time,
      'venue': instance.venue,
      'description': instance.description,
      'budget': instance.budget,
      'guests': instance.guests,
      'checklist': instance.checklist,
    };

const _$PartyThemeEnumMap = {
  PartyTheme.birthday: 'birthday',
  PartyTheme.adoption: 'adoption',
  PartyTheme.halloween: 'halloween',
  PartyTheme.christmas: 'christmas',
  PartyTheme.custom: 'custom',
};
