import 'package:api_project/controller/fav_download_controller.dart';
import 'package:api_project/controller/movie_provider.dart';
import 'package:api_project/model/movie_model.dart';
import 'package:api_project/views/widgets/common_widget.dart';
import 'package:api_project/views/widgets/home_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class Moviedetailpage extends StatelessWidget {
  final int id;                    // REAL TMDB ID
  final String titleName;
  final String orginalLang;
  final String image;
  final String about;
  final String releaseDate;
  final String movieOrSeries;

  const Moviedetailpage({
    super.key,
    required this.id,
    required this.titleName,
    required this.orginalLang,
    required this.image,
    required this.about,
    required this.releaseDate,
    required this.movieOrSeries,
  });

  @override
  Widget build(BuildContext context) {
    // FINAL correct MovieModel
    final movieModel = MovieModel(
      id: id,                                // FIXED
      title: titleName,
      posterPath: image,
      overview: about,
      releaseDate: releaseDate,
      originalLanguage: orginalLang,
      adult: null,
      backdropPath: null,
      originalTitle: null,
      originalName: null,
      name: null,
      popularity: null,
      firstAirDate: null,
      video: null,
      voteAverage: null,
      voteCount: null,
      mediaType: null,
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: textCusomBold(titleName, 24),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER IMAGE
            Stack(
              children: [
                Image.network(
                  image,
                  height: 450,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 160),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.black,
                      child: const Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // BODY CONTENT
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textCusomBold(titleName, 28),

                  Row(
                    children: [
                      textCustom(releaseDate, 20),
                      const SizedBox(width: 20),
                      textCustom(orginalLang.toUpperCase(), 20),
                      const SizedBox(width: 20),
                      const Icon(Icons.hd, color: Colors.white),
                    ],
                  ),

                  const Gap(15),

                  // PLAY BUTTON
                  Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow, size: 34),
                        Text("Play",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  const Gap(10),

                  // DOWNLOAD BUTTON (provider)
                  GestureDetector(
                    onTap: () {
                      Provider.of<FavDownloadController>(context, listen: false)
                          .addToDownload(movieModel);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Added to Downloads"),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(8)),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.download, size: 34),
                          Text("Download",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),

                  const Gap(15),

                  textCustom(movieOrSeries, 20),
                  const Gap(10),
                  textCustom(about, 18),

                  const Gap(20),

                  // ACTION ROW
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // FAVOURITE BUTTON
                        GestureDetector(
                          onTap: () {
                            Provider.of<FavDownloadController>(context,
                                    listen: false)
                                .addToFav(movieModel);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Added to Favourites")),
                            );
                          },
                          child: Column(
                            children: [
                              const Icon(Icons.favorite,
                                  color: Colors.red, size: 35),
                              textCustom("Favourite", 20),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            const Icon(Icons.thumb_up,
                                color: Colors.white, size: 35),
                            textCustom("Rate", 20),
                          ],
                        ),

                        Column(
                          children: [
                            const Icon(Icons.share,
                                color: Colors.white, size: 35),
                            textCustom("Share", 20),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Gap(30),

                  // RECOMMENDED MOVIES
                  Consumer<MovieController>(
                    builder: (context, value, _) {
                      return Column(
                        children: [
                          movieContainer(movieCategories: value.topRated),
                          const Gap(10),
                          movieContainer(movieCategories: value.tvShow),
                          const Gap(10),
                          movieContainer(movieCategories: value.movies),
                        ],
                      );
                    },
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
