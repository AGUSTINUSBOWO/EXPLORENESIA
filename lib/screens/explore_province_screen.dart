import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'explore_detail_screen.dart';

class ExploreProvinceScreen extends StatelessWidget {
  final String provinceName;

  const ExploreProvinceScreen({Key? key, required this.provinceName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Place> places = MockDataService.getPlacesByProvince(provinceName);

    return Scaffold(
      appBar: AppBar(
        title: Text(provinceName),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExploreDetailScreen(place: place),
                  ),
                );
              },
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                    child: Image.network(
                      place.imageUrl,
                      width: 120,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, e, s) => Container(width: 120, height: 100, color: Colors.grey[200], child: const Icon(Icons.broken_image)),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            place.description,
                            style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey, size: 30),
                  const SizedBox(width: 8),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}