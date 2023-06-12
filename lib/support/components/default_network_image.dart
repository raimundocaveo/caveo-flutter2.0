import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../placeholders/loading_placeholder.dart';

class DefaultNetworkImage extends StatelessWidget {
  final String path;

  const DefaultNetworkImage({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: path,
      placeholder: (_, __) => const LoadingPlaceholder(),
      errorWidget: (_, __, ___) => const Icon(Icons.error),
    );
  }
}
