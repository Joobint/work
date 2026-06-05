import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'image_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<ImageProviderClass>()
          .getImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Picsum Gallery',
        ),
        centerTitle: true,
      ),
      body: Consumer<ImageProviderClass>(
        builder:
            (context, provider, child) {

          if (provider.isLoading) {
            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (provider.errorMessage
              .isNotEmpty) {
            return Center(
              child: Text(
                provider.errorMessage,
              ),
            );
          }

          return RefreshIndicator(
            onRefresh:
            provider.getImages,
            child: ListView.builder(
              itemCount:
              provider.images.length,
              itemBuilder:
                  (context, index) {

                final image =
                provider.images[index];

                return Card(
                  margin:
                  const EdgeInsets.all(
                    12,
                  ),
                  elevation: 5,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [

                      ClipRRect(
                        borderRadius:
                        const BorderRadius
                            .vertical(
                          top: Radius
                              .circular(
                            15,
                          ),
                        ),
                        child:
                        Image.network(
                          image.downloadUrl,
                          height: 220,
                          width:
                          double.infinity,
                          fit:
                          BoxFit.cover,
                          loadingBuilder:
                              (
                              context,
                              child,
                              loadingProgress,
                              ) {
                            if (loadingProgress ==
                                null) {
                              return child;
                            }

                            return const SizedBox(
                              height:
                              220,
                              child:
                              Center(
                                child:
                                CircularProgressIndicator(),
                              ),
                            );
                          },
                          errorBuilder:
                              (
                              context,
                              error,
                              stackTrace,
                              ) {
                            return const SizedBox(
                              height:
                              220,
                              child:
                              Center(
                                child:
                                Icon(
                                  Icons
                                      .broken_image,
                                  size:
                                  50,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Padding(
                        padding:
                        const EdgeInsets
                            .all(
                          12,
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            Text(
                              image.author,
                              style:
                              const TextStyle(
                                fontSize:
                                18,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 5,
                            ),

                            Text(
                              "Image ID: ${image.id}",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}