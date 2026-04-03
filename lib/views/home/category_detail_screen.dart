import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../util/image_http_headers.dart';
import '../../models/place.dart';
import 'place_detail_screen.dart';

class CategoryDetailScreen extends StatelessWidget {
  final PlaceCategory category;
  final String title;
  final String emoji;

  const CategoryDetailScreen({
    super.key,
    required this.category,
    required this.title,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    final places = allMumbaiPlaces.where((p) => p.category == category).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('$emoji  $title'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: category == PlaceCategory.cultural 
        ? _buildSectionedCulturalList(context)
        : ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: places.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) => _buildPlaceItem(context, places[index]),
          ),
    );
  }

  Widget _buildSectionedCulturalList(BuildContext context) {
    final galleries = allMumbaiPlaces.where((p) => p.id.startsWith('art_')).toList();
    final museums = allMumbaiPlaces.where((p) => p.id.startsWith('mus_')).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader(context, '🎨 Art Galleries'),
        const SizedBox(height: 12),
        ...galleries.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildPlaceItem(context, p),
        )),
        const SizedBox(height: 16),
        _buildSectionHeader(context, '🏛️ Museums'),
        const SizedBox(height: 12),
        ...museums.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildPlaceItem(context, p),
        )),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildPlaceItem(BuildContext context, MumbaiPlace place) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PlaceDetailScreen(place: place)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: place.imageUrl,
                  httpHeaders: kTripifyImageRequestHeaders,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.broken_image, size: 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          place.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 12, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6)),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                place.location,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (place.priceRange != null || place.entryFee != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            place.entryFee ?? place.priceRange!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
