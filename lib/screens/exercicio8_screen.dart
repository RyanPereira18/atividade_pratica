import 'package:flutter/material.dart';

class Exercicio8Screen extends StatelessWidget {
  const Exercicio8Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Curso de PHP Moderno"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Fábio Junior Alves"),
              accountEmail: Text("faguanil@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text("FJ", style: TextStyle(fontSize: 40.0)),
              ),
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Curso de Flutter'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Curso de PHP'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Curso de JAVA'),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configurações'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Stack(
            children: [
              Image.network(
                'https://picsum.photos/seed/mainplayer/600/300',
                fit: BoxFit.cover,
                height: 220,
                width: double.infinity,
              ),
              Positioned.fill(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Curso de PHP Moderno - Módulo 1 - Curso em Vídeo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '1/44 Curso em Vídeo',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildActionButton(Icons.thumb_up_alt_outlined, '12K'),
                      const SizedBox(width: 20),
                      _buildActionButton(Icons.thumb_down_alt_outlined, 'Não gostei'),
                      const SizedBox(width: 20),
                      _buildActionButton(Icons.share, 'Compartilhar'),
                      const SizedBox(width: 20),
                      _buildActionButton(Icons.download, 'Download'),
                      const SizedBox(width: 20),
                      _buildActionButton(Icons.playlist_add, 'Salvar'),
                      const SizedBox(width: 20),
                      _buildActionButton(Icons.analytics_outlined, 'Estatísticas'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          _videoSugerido(
            thumbnailUrl: 'https://picsum.photos/seed/php1/160/90',
            titulo: 'MÓDULO 01 - SEU NOVO CURSO DE PHP',
            canal: '@CursoemVideo de PHP',
            duracao: '9:30',
          ),
          _videoSugerido(
            thumbnailUrl: 'https://picsum.photos/seed/php2/160/90',
            titulo: 'ESSE CURSO É PRA MIM? - Programação Web',
            canal: '@CursoemVideo de PHP - Gustavo Guanabara',
            duracao: '14:34',
          ),
          _videoSugerido(
            thumbnailUrl: 'https://picsum.photos/seed/php3/160/90',
            titulo: 'LISTA TOP 6 LIVROS DE PHP - Para Acelerar',
            canal: '@CursoemVideo de PHP - Gustavo Guanabara',
            duracao: '12:23',
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey[800]),
        const SizedBox(height: 4),
        Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 12)),
      ],
    );
  }

  Widget _videoSugerido({required String thumbnailUrl, required String titulo, required String canal, required String duracao}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Image.network(
                thumbnailUrl,
                width: 160,
                height: 90,
                fit: BoxFit.cover,
              ),
              Container(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                color: Colors.black.withOpacity(0.8),
                child: Text(duracao, style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  canal,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}