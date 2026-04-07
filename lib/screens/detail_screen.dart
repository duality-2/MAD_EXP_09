import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/destination.dart';
import '../providers/travel_provider.dart';
import '../widgets/star_rating.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destination = ModalRoute.of(context)!.settings.arguments as Destination;
    final provider = Provider.of<TravelProvider>(context);
    final isLiked = provider.isLiked(destination.id);
    final currentRating = provider.getRating(destination.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(destination.name),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onDoubleTap: () {
                provider.toggleLike(destination.id);
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Hero(
                    tag: destination.id,
                    child: Image.network(
                      destination.imageUrl,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if (isLiked)
                    const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 80,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    destination.country,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  StarRating(
                    rating: currentRating,
                    onRatingChanged: (rating) {
                      provider.setRating(destination.id, rating);
                    },
                  ),
                  const SizedBox(height: 16),

                  GestureDetector(
                    onLongPress: () async {
                      await Clipboard.setData(ClipboardData(text: destination.description));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Description copied to clipboard!')),
                        );
                      }
                    },
                    child: Text(
                      destination.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('Go Back', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
