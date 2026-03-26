import 'artist_repository.dart';
import '../../../model/artists/artist.dart';
import '../../dtos/artist_dto.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ArtistRepositoryFirebase extends ArtistRepository {
  final Uri artistUri = Uri.https(
    'w9-database-bbd01-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json',
  );

  @override
  Future<List<Artist>> fetchArtists() async {
    final http.Response response = await http.get(artistUri);
    if (response.statusCode == 200) {
      List<Artist> artists = [];
      Map<String, dynamic> artistJson = json.decode(response.body);
      for (var entry in artistJson.entries) {
        final eachArtist = ArtistDto.fromJson(entry.key, entry.value);
        artists.add(eachArtist);
      }
      return artists;
    } else {
      throw Exception('Failed to load artists');
    }
  }
}
