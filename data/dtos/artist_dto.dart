import 'package:blabla/temp/w6_practices/model/songs/song.dart';

import '../../model/artists/artist.dart';

class ArtistDto {
  static String genreKey = 'genre';
  static String imageUrlKey = 'imageUrl';
  static String nameKey = 'name';
  static Artist fromJson(String id, Map<String, dynamic> json) {
    assert(json[genreKey] is String);
    assert(json[imageUrlKey] is String);
    assert(json[nameKey] is String);
    return Artist(
      id: id,
      genre: json[genreKey],
      imageUrl: Uri.parse(json[imageUrlKey]),
      name: json[nameKey],
    );
  }

  Map<String, dynamic> toJson(Artist artist) {
    return {
      genreKey: artist.genre,
      imageUrlKey: artist.imageUrl.toString(),
      nameKey: artist.name,
    };
  }
}
