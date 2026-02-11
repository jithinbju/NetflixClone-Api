import 'package:api_project/controller/fav_download_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gap/gap.dart';

class FavScreen extends StatelessWidget {
  const FavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavDownloadController>(context);

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Favourites",
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
        centerTitle: true,
      ),

      // BODY
      body: provider.favs.isEmpty
          ? const Center(
              child: Text(
                "No favourite movies yet",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(15),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Your Favourites",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
                const Gap(10),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.favs.length,
                    itemBuilder: (context, index) {
                      final movie = provider.favs[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // POSTER IMAGE
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                movie.posterPath ?? "",
                                height: 120,
                                width: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.error,
                                        color: Colors.red, size: 40),
                              ),
                            ),

                            const Gap(12),

                            // MOVIE TITLE
                            Expanded(
                              child: Text(
                                movie.title ?? "Unknown Title",
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            // DELETE BUTTON
                            IconButton(
                              onPressed: () {
                                Provider.of<FavDownloadController>(context,
                                        listen: false)
                                    .removeFromFav(movie.id ?? 0);
                              },
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
