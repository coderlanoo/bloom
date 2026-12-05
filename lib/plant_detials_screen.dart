import 'package:flutter/material.dart';

const _plants = {
'Monstera': (
image: 'assets/Plant/monstera.jpg',
about: 'A tropical plant with large green leaves and natural splits.',
watering: 'Water when the top layer of soil feels dry.',
light: 'Bright, indirect light.',
),
'Peace Lily': (
image: 'assets/Plant/photo_2026-12-03_16-19-01.jpg',
about: 'An indoor plant with glossy green leaves and white blooms.',
watering: 'Water when the soil surface starts to dry.',
light: 'Indirect light. Avoid harsh direct sunlight.',
),
'Lavender': (
image: 'assets/Plant/lavender.jpg',
about: 'A fragrant plant with purple flowers and narrow leaves.',
watering: 'Let the soil dry between waterings.',
light: 'Full sun.',
),
};

class PlantPhoto extends StatelessWidget {
const PlantPhoto({
super.key,
required this.name,
required this.emoji,
required this.width,
required this.height,
});

final String name;
final String emoji;
final double width;
final double height;

@override
Widget build(BuildContext context) {
return Hero(
tag: 'plant-photo-$name',
child: ClipRRect(
borderRadius: BorderRadius.circular(16),
child: Image.asset(
_plants[name]!.image,
width: width,
height: height,
fit: BoxFit.cover,
semanticLabel: 'Photo of $name',
errorBuilder: (context, error, stackTrace) => Container(
width: width,
height: height,
color: const Color(0xFFE5E8D9),
alignment: Alignment.center,
child: Text(emoji, style: const TextStyle(fontSize: 36)),
),
),
),
);
}
}

class PlantDetailsScreen extends StatelessWidget {
const PlantDetailsScreen({
super.key,
required this.name,
required this.emoji,
});

final String name;
final String emoji;

@override
Widget build(BuildContext context) {
final plant = _plants[name]!;

return Scaffold(
  backgroundColor: const Color(0xFFF5F0E6),
  appBar: AppBar(
    backgroundColor: const Color(0xFFF5F0E6),
    foregroundColor: const Color(0xFF526344),
    title: Text(name),
  ),
  body: ListView(
    padding: const EdgeInsets.all(24),
    children: [
      PlantPhoto(
        name: name,
        emoji: emoji,
        width: double.infinity,
        height: 250,
      ),
      const SizedBox(height: 24),
      Text(
        'About this plant',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 8),
      Text(plant.about),
      const SizedBox(height: 16),
      Card(
        child: ListTile(
          leading: const Icon(Icons.water_drop_outlined),
          title: const Text('Watering'),
          subtitle: Text(plant.watering),
        ),
      ),
      Card(
        child: ListTile(
          leading: const Icon(Icons.wb_sunny_outlined),
          title: const Text('Light'),
          subtitle: Text(plant.light),
        ),
      ),
    ],
  ),
);
}
}
