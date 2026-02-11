import 'package:api_project/controller/fav_download_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../widgets/common_widget.dart';

class DownloadScreen extends StatelessWidget {
  const DownloadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavDownloadController>(context);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Image.asset('assets/maxresdefault.jpg'),
        leadingWidth: 100,
        toolbarHeight: 70,
        title: const Text(
          'Downloads',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: provider.downloads.isEmpty
          ? Center(
              child: textCustom(
                "No downloads available",
                22,
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: textCustom("Your Downloads", 20),
                  ),
                ),
                const Gap(10),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.downloads.length,
                    itemBuilder: (context, index) {
                      final movie = provider.downloads[index];

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 110,
                            width: 170,
                            margin: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                movie.posterPath ?? "",
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.image_not_supported,
                                        size: 50, color: Colors.red),
                              ),
                            ),
                          ),

                          const Gap(10),

                          Expanded(
                            child: Text(
                              movie.title ?? "Unknown",
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600),
                              maxLines: 2,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              Provider.of<FavDownloadController>(context,
                                      listen: false)
                                  .removeFromDownload(movie.id ?? 0);
                            },
                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
