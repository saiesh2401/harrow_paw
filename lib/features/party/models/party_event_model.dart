import 'package:json_annotation/json_annotation.dart';

part 'party_event_model.g.dart';

enum PartyTheme { birthday, adoption, halloween, christmas, custom }

@JsonSerializable()
class PartyGuest {
  final String name;
  final String petName;
  final String petType;
  final bool rsvp;

  PartyGuest({
    required this.name,
    required this.petName,
    required this.petType,
    required this.rsvp,
  });

  factory PartyGuest.fromJson(Map<String, dynamic> json) =>
      _$PartyGuestFromJson(json);
  Map<String, dynamic> toJson() => _$PartyGuestToJson(this);
}

@JsonSerializable()
class PartyEvent {
  final String id;
  final String title;
  final String petName;
  final PartyTheme theme;
  final DateTime date;
  final String time;
  final String venue;
  final String description;
  final int budget;
  final List<PartyGuest> guests;
  final List<String> checklist;

  PartyEvent({
    required this.id,
    required this.title,
    required this.petName,
    required this.theme,
    required this.date,
    required this.time,
    required this.venue,
    required this.description,
    required this.budget,
    required this.guests,
    required this.checklist,
  });

  factory PartyEvent.fromJson(Map<String, dynamic> json) =>
      _$PartyEventFromJson(json);
  Map<String, dynamic> toJson() => _$PartyEventToJson(this);

  String get themeText {
    switch (theme) {
      case PartyTheme.birthday:
        return 'Birthday Party';
      case PartyTheme.adoption:
        return 'Adoption Celebration';
      case PartyTheme.halloween:
        return 'Halloween Party';
      case PartyTheme.christmas:
        return 'Christmas Party';
      case PartyTheme.custom:
        return 'Custom Party';
    }
  }

  int get confirmedGuests => guests.where((g) => g.rsvp).length;
}
