class Destination {
  final String id;
  final String name;
  final String country;
  final String description;
  final String imageUrl;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrl,
  });
}

List<Destination> globalDestinations = [
  Destination(
    id: 'dest1', 
    name: 'Eiffel Tower', 
    country: 'France', 
    description: 'Iconic iron lattice tower on the Champ de Mars in Paris.',
    imageUrl: 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=600&q=80',
  ),
  Destination(
    id: 'dest2', 
    name: 'Colosseum', 
    country: 'Italy', 
    description: 'Oval amphitheatre in the centre of the city of Rome.',
    imageUrl: 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=600&q=80',
  ),
  Destination(
    id: 'dest3', 
    name: 'Taj Mahal', 
    country: 'India', 
    description: 'An ivory-white marble mausoleum on the right bank of the river Yamuna in Agra.',
    imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=600&q=80',
  ),
  Destination(
    id: 'dest4', 
    name: 'Statue of Liberty', 
    country: 'USA', 
    description: 'A colossal neoclassical sculpture on Liberty Island in New York Harbor.',
    imageUrl: 'https://images.unsplash.com/photo-1605130284535-11dd9eedc58a?auto=format&fit=crop&w=600&q=80',
  ),
  Destination(
    id: 'dest5', 
    name: 'Great Wall of China', 
    country: 'China', 
    description: 'Series of fortifications across the historical northern borders of ancient Chinese states.',
    imageUrl: 'https://images.unsplash.com/photo-1508804185872-d7badad00f7d?auto=format&fit=crop&w=600&q=80',
  ),
];
