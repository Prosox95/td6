import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/serie_provider.dart';

class SerieListScreen extends StatefulWidget {
  const SerieListScreen({super.key});

  @override
  State<SerieListScreen> createState() => _SerieListScreenState();
}

class _SerieListScreenState extends State<SerieListScreen> {
  @override
  void initState() {
    super.initState();
    // Déclenche le chargement après le premier rendu de l'interface
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SerieProvider>().fetchSeries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SérieListe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () =>
                context.go('/favoris'), // Navigation vers l'écran favoris
          ),
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () =>
                context.go('/watchlist'), // Navigation vers l'écran watchlist
          ),
        ],
      ),
      body: Consumer<SerieProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          if (provider.series.isEmpty) {
            return const Center(child: Text('Aucune série trouvée.'));
          }

          return ListView.builder(
            itemCount: provider.series.length,
            itemBuilder: (context, index) {
              final serie = provider.series[index];
              return ListTile(
                leading: serie.imageUrl != null
                    ? Image.network(
                        serie.imageUrl!,
                        width: 50,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.tv),
                title: Text(serie.nom),
                subtitle: Text('${serie.genre} • ${serie.statut}'),
                trailing: serie.note != null
                    ? Text('⭐ ${serie.note!.toStringAsFixed(1)}')
                    : null,
                onTap: () => context.go(
                  '/serie/${serie.id}',
                ), // Navigation vers le détail
              );
            },
          );
        },
      ),
    );
  }
}
