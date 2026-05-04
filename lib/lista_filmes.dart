import 'package:flutter/material.dart';

// ─── Modelo de dados ─────────────────────────────────────────────────────────

class Filme {
  final String imagem;
  Filme({required this.imagem});
}

// ─── Listas de filmes ─────────────────────────────────────────────────────────

final List<Filme> lancamentos = [
  Filme(imagem: 'assets/img/l1.jpg'),
  Filme(imagem: 'assets/img/l2.jpg'),
  Filme(imagem: 'assets/img/l3.jpg'),
  Filme(imagem: 'assets/img/l4.jpg'),
  Filme(imagem: 'assets/img/l5.jpg'),
  Filme(imagem: 'assets/img/l6.jpg'),
  Filme(imagem: 'assets/img/l7.jpg'),
  Filme(imagem: 'assets/img/l8.jpg'),
  Filme(imagem: 'assets/img/l9.jpg'),
  Filme(imagem: 'assets/img/l10.jpg'),
];

final List<Filme> emAlta = [
  Filme(imagem: 'assets/img/a1.jpg'),
  Filme(imagem: 'assets/img/a2.jpg'),
  Filme(imagem: 'assets/img/a3.jpg'),
  Filme(imagem: 'assets/img/a4.jpg'),
  Filme(imagem: 'assets/img/a5.jpg'),
  Filme(imagem: 'assets/img/a6.jpg'),
  Filme(imagem: 'assets/img/a7.jpg'),
  Filme(imagem: 'assets/img/a8.jpg'),
  Filme(imagem: 'assets/img/a9.jpg'),
  Filme(imagem: 'assets/img/a10.jpg'),
];

final List<Filme> popular = [
  Filme(imagem: 'assets/img/p1.jpg'),
  Filme(imagem: 'assets/img/p2.jpg'),
  Filme(imagem: 'assets/img/p3.jpg'),
  Filme(imagem: 'assets/img/p4.jpg'),
  Filme(imagem: 'assets/img/p5.jpg'),
  Filme(imagem: 'assets/img/p6.jpg'),
  Filme(imagem: 'assets/img/p7.jpg'),
  Filme(imagem: 'assets/img/p8.jpg'),
  Filme(imagem: 'assets/img/p9.jpg'),
  Filme(imagem: 'assets/img/p11.jpg')
  
];

class ListaFilmes extends StatelessWidget {
  const ListaFilmes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),


     
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
        
       
          const SizedBox(height: 8),

          
          _SecaoFilmes(
            titulo: 'Popular na Netlfix',
            filmes: popular,
            alturaCard: 220,
          ),
          _SecaoFilmes(
            titulo: 'Lançamentos',
            filmes: lancamentos,
            alturaCard: 220,
          ),
          _SecaoFilmes(titulo: 'Em Alta', filmes: emAlta, alturaCard: 220),
          
        ],
      ),

      
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF141414),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: 'games'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Downloads'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Mais'),
        ],
      ),
    );
  }
}



// ─── Seção com título + lista horizontal ──────────────────────────────────────

class _SecaoFilmes extends StatelessWidget {
  final String titulo;
  final List<Filme> filmes;
  final double alturaCard;

  const _SecaoFilmes({
    required this.titulo,
    required this.filmes,
    required this.alturaCard,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Título da seção
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
          child: Text(
            titulo,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // ListView horizontal
        SizedBox(
          height: alturaCard,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: filmes.length,
            itemBuilder: (context, index) {
              return _CardFilme(filme: filmes[index], altura: alturaCard);
            },
          ),
        ),
      ],
    );
  }
}

// ─── Card individual de filme ─────────────────────────────────────────────────

class _CardFilme extends StatelessWidget {
  final Filme filme;
  final double altura;

  const _CardFilme({required this.filme, required this.altura});

  @override
  Widget build(BuildContext context) {
   
    return Container(
      width: altura * 0.67,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Imagem do poster
            Image.asset(
              filme.imagem,
              fit: BoxFit.cover,
            ),

            
          ],
        ),
      ),
    );
  }
}
