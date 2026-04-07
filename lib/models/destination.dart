class Destination {
  final String id;
  final String name;
  final String country;
  final String description;

  String get imageUrl => 'https://picsum.photos/seed/$id/600/400';

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
  });
}

List<Destination> globalDestinations = [
  Destination(id: 'dest1', name: 'Eiffel Tower', country: 'France', description: 'Iconic iron lattice tower on the Champ de Mars in Paris.'),
  Destination(id: 'dest2', name: 'Colosseum', country: 'Italy', description: 'Oval amphitheatre in the centre of the city of Rome.'),
  Destination(id: 'dest3', name: 'Taj Mahal', country: 'India', description: 'An ivory-white marble mausoleum on the right bank of the river Yamuna in Agra.'),
  Destination(id: 'dest4', name: 'Statue of Liberty', country: 'USA', description: 'A colossal neoclassical sculpture on Liberty Island in New York Harbor.'),
  Destination(id: 'dest5', name: 'Great Wall of China', country: 'China', description: 'Series of fortifications across the historical northern borders of ancient Chinese states.'),
];
