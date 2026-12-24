import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import 'species_detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  final AppState appState;

  const BookmarksScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final bookmarked = appState.allSpecies
            .where((s) => appState.bookmarks.contains(s.id))
            .toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Bookmarked Species')),
          body: bookmarked.isEmpty
              ? const Center(child: Text('No bookmarked snake species yet.'))
              : ListView.builder(
                  itemCount: bookmarked.length,
                  itemBuilder: (context, index) {
                    final s = bookmarked[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(s.commonName),
                        subtitle: Text(s.scientificName),
                        trailing: IconButton(
                          icon: const Icon(Icons.bookmark_remove_outlined),
                          onPressed: () => appState.toggleBookmark(s.id),
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => SpeciesDetailScreen(
                              appState: appState,
                              species: s,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
