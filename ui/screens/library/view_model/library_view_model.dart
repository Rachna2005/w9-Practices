import 'package:flutter/material.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';
import '../../../utils/async_value.dart';
import '../../../../model/artists/artist.dart';
import '../../../../data/repositories/artists/artist_repository.dart';
import '../../../../model/song_artist.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  final ArtistRepository artistRepository;

  AsyncValue<List<Song>> songsValue = AsyncValue.loading();
  AsyncValue<List<SongArtist>> songWithArtist = AsyncValue.loading();

  LibraryViewModel({
    required this.songRepository,
    required this.playerState,
    required this.artistRepository,
  }) {
    playerState.addListener(notifyListeners);

    // init
    _init();
  }

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  void _init() async {
    // fetchSong();
    fetchSongWithArtist();
  }

  void fetchSongWithArtist() async {
    // 1- Loading state
    songWithArtist = AsyncValue.loading();
    notifyListeners();

    try {
      // 2- Fetch is successfull
      List<Song> songs = await songRepository.fetchSongs();
      List<Artist> artists = await artistRepository.fetchArtists();
      List<SongArtist> result = [];
      Map<String, Artist> artistsMap = {
        for (var artist in artists) artist.id: artist,
      };

      for (var song in songs) {
        final findArtist = artistsMap[song.artist];
        SongArtist songWithArtist = SongArtist(
          song: song,
          name: findArtist?.name ?? "Unknown",
          genre: findArtist?.genre ?? "Unknown",
        );
        result.add(songWithArtist);
      }
      songWithArtist = AsyncValue.success(result);
    } catch (e) {
      // 3- Fetch is unsucessfull

      songWithArtist = AsyncValue.error(e);
    }
    notifyListeners();
  }

  void fetchSong() async {
    // 1- Loading state
    songsValue = AsyncValue.loading();
    notifyListeners();

    try {
      // 2- Fetch is successfull
      List<Song> songs = await songRepository.fetchSongs();

      songsValue = AsyncValue.success(songs);
    } catch (e) {
      // 3- Fetch is unsucessfull
      songsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  void start(Song song) => playerState.start(song);
  void stop(Song song) => playerState.stop();
}
