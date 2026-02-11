import 'package:api_project/controller/movie_provider.dart';
import 'package:api_project/views/movieDetailPage/movieDetailPage.dart';
import 'package:api_project/views/widgets/search_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gap/gap.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MovieController>(context, listen: false).searchFn();
    });
    super.initState();
  }

  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leadingWidth: 60,
        toolbarHeight: 70,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/maxresdefault.jpg', fit: BoxFit.cover),
        ),
        title: Consumer<MovieController>(
          builder: (context, value, child) {
            return searchBarCustom(
              hintText: "Search",
              searchController: value.searchController,
              onSubmit: (search) => value.searchFn(),
            );
          },
        ),
      ),

      // BODY
      body: Consumer<MovieController>(
        builder: (context, value, child) {
          
          // LOADING State
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // IF SEARCHED BUT NO RESULTS
          if (value.searchList.isEmpty && value.searchController.text.isNotEmpty) {
            return const Center(
              child: Text("No data found",
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            );
          }

          // DEFAULT → SHOW POPULAR MOVIES IF NOTHING TYPED
          if (value.searchList.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(15),
                const Padding(
                  padding: EdgeInsets.only(left: 10, top: 20),
                  child: Text(
                    "Most Searches",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: value.movies.length,
                    itemBuilder: (context, index) {
                      final movie = value.movies[index];
                      final imgUrl = "${value.imagePath}${movie.posterPath}";

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Moviedetailpage(
                                id: movie.id ?? 0,           // FIXED ID
                                titleName: movie.title ?? '',
                                orginalLang: movie.originalLanguage ?? '',
                                image: imgUrl,
                                about: movie.overview ?? '',
                                releaseDate: movie.releaseDate ?? '',
                                movieOrSeries: movie.mediaType ?? '',
                              ),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: imgUrl,
                            placeholder: (context, url) =>
                                const Center(child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) =>
                                const Center(child: Icon(Icons.error)),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }

          // SEARCH RESULTS VIEW
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(30),
                const Text(
                  "Top Searches",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: value.searchList.length,
                    itemBuilder: (context, index) {
                      final data = value.searchList[index];
                      final imgUrl = "${value.imagePath}${data.backdropPath ?? data.posterPath}";

                      return Row(
                        children: [
                          // IMAGE + Navigation
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Moviedetailpage(
                                    id: data.id ?? 0,              // FIXED ID
                                    titleName: data.title ??
                                        data.name ??
                                        data.originalTitle ??
                                        data.originalName ??
                                        '',
                                    orginalLang: data.originalLanguage ?? '',
                                    image: imgUrl,
                                    about: data.overview ?? '',
                                    releaseDate: data.releaseDate ?? '',
                                    movieOrSeries: data.mediaType ?? '',
                                  ),
                                ),
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                height: 130,
                                width: 180,
                                child: CachedNetworkImage(
                                  imageUrl: imgUrl,
                                  placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Center(child: Icon(Icons.error)),
                                ),
                              ),
                            ),
                          ),

                          const Gap(20),

                          // TITLE
                          Expanded(
                            child: Text(
                              data.title ??
                                  data.originalTitle ??
                                  data.originalName ??
                                  data.name ??
                                  "No Title",
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 20),
                            ),
                          ),

                          const Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Icon(Icons.play_arrow, color: Colors.white),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
