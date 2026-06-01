import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';

import 'fullscreen.dart';

class Wallpaper extends StatefulWidget {
  const Wallpaper({super.key});

  @override
  State<Wallpaper> createState() => _WallpaperState();
}

class _WallpaperState extends State<Wallpaper> {
  List<dynamic> images = [];
  int page = 1;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchApi();
  }

  Future<void> fetchApi() async {
    final response = await http.get(
      Uri.parse('https://api.pexels.com/v1/curated?per_page=80'),
      headers: {
        'Authorization':
            'hUA8ahdH6EvmpFXrK4F2iy2ZK0xTJ86ZFqAFAvYUwVK1DYFAOjAaUcf34',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load wallpapers: ${response.statusCode}');
    }

    final result = jsonDecode(response.body) as Map<String, dynamic>;

    setState(() {
      images = List<dynamic>.from(result['photos'] ?? []);
      loading = false;
    });
  }

  Future<void> loadMore() async {
    page++;

    final response = await http.get(
      Uri.parse('https://api.pexels.com/v1/curated?per_page=80&page=$page'),
      headers: {
        'Authorization':
            'hUA8ahdH6EvmpFXrK4F2iy2ZK0xTJ86ZFqAFAvYUwVK1DYFAOjAaUcf34',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load more wallpapers: ${response.statusCode}');
    }

    final result = jsonDecode(response.body) as Map<String, dynamic>;

    setState(() {
      images.addAll(List<dynamic>.from(result['photos'] ?? []));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Pexels Wallpapers",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: loadMore,
        child: const Icon(Icons.add),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: images.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: .7,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FullScreen(
                          imageurl: images[index]['src']['large2x'],
                        ),
                      ),
                    );
                  },
                  child: Hero(
                    tag: images[index]['id'],
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: images[index]['src']['medium'],
                        fit: BoxFit.cover,
                        placeholder: (_, __) =>
                            const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
