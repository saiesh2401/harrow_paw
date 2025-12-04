import '../models/party_event_model.dart';

class MockPartyData {
  static List<PartyEvent> getPartyEvents() {
    return [
      PartyEvent(
        id: '1',
        title: 'Max\'s 3rd Birthday Bash',
        petName: 'Max',
        theme: PartyTheme.birthday,
        date: DateTime.now().add(const Duration(days: 7)),
        time: '3:00 PM',
        venue: 'Central Park Dog Area',
        description:
            'Celebrating Max turning 3! Join us for treats, games, and fun.',
        budget: 5000,
        guests: [
          PartyGuest(
            name: 'Sarah',
            petName: 'Luna',
            petType: 'Cat',
            rsvp: true,
          ),
          PartyGuest(
            name: 'Mike',
            petName: 'Buddy',
            petType: 'Dog',
            rsvp: true,
          ),
          PartyGuest(
            name: 'Emily',
            petName: 'Charlie',
            petType: 'Dog',
            rsvp: false,
          ),
        ],
        checklist: [
          'Order birthday cake',
          'Buy party decorations',
          'Prepare goodie bags',
          'Book photographer',
          'Send invitations',
        ],
      ),
      PartyEvent(
        id: '2',
        title: 'Luna\'s Adoption Anniversary',
        petName: 'Luna',
        theme: PartyTheme.adoption,
        date: DateTime.now().add(const Duration(days: 14)),
        time: '5:00 PM',
        venue: 'Home Garden',
        description:
            'One year since we adopted Luna! Small gathering with close friends.',
        budget: 3000,
        guests: [
          PartyGuest(
            name: 'John',
            petName: 'Rocky',
            petType: 'Dog',
            rsvp: true,
          ),
          PartyGuest(
            name: 'Lisa',
            petName: 'Whiskers',
            petType: 'Cat',
            rsvp: true,
          ),
        ],
        checklist: [
          'Prepare snacks',
          'Set up photo booth',
          'Buy adoption anniversary banner',
        ],
      ),
      PartyEvent(
        id: '3',
        title: 'Halloween Costume Party',
        petName: 'All Pets',
        theme: PartyTheme.halloween,
        date: DateTime.now().add(const Duration(days: 30)),
        time: '6:00 PM',
        venue: 'Community Pet Park',
        description: 'Spooky fun for all pets! Costume contest with prizes.',
        budget: 8000,
        guests: [
          PartyGuest(
            name: 'David',
            petName: 'Bella',
            petType: 'Dog',
            rsvp: false,
          ),
          PartyGuest(
            name: 'Anna',
            petName: 'Milo',
            petType: 'Cat',
            rsvp: false,
          ),
          PartyGuest(name: 'Tom', petName: 'Rex', petType: 'Dog', rsvp: true),
        ],
        checklist: [
          'Buy Halloween decorations',
          'Order pet costumes',
          'Arrange prizes for contest',
          'Book DJ',
          'Prepare themed treats',
        ],
      ),
    ];
  }
}
