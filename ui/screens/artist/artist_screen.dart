import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view_model/artist_view_model.dart';
import '../../../data/repositories/artists/artist_repository.dart';
import 'widget/artist_content.dart';

class ArtistScreen extends StatelessWidget {
  const ArtistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          ArtistViewModel(artistRepo: context.read<ArtistRepository>()),
      child: ArtistContent(),
    );
  }
}
