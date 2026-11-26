import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookApp',
      theme: ThemeData.dark(),
      home: const MainNavigatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigatorScreen extends StatefulWidget {
  const MainNavigatorScreen({super.key});

  @override
  State<MainNavigatorScreen> createState() => _MainNavigatorScreenState();
}

class _MainNavigatorScreenState extends State<MainNavigatorScreen> {
  int _currentIndex = 0;

  // NOTE: editions / years below are sample data. Replace with your real data.
  final List<Map<String, dynamic>> _books = [
    {
      'title': '1984',
      'author': 'George Orwell',
      'originalYear': 1949,
      'rating': 5.0,
      'editions': [
        {
          'publisher': 'Companhia das Letras',
          'year': 2009,
          'cover': 'assets/images/1984.jpg',
        },
        {
          'publisher': 'Antofágica',
          'year': 2022,
          'cover': 'assets/images/1984dois.jpg',
        },
        {
          'publisher': 'Aleph',
          'year': 2021,
          'cover': 'assets/images/1984tres.jpg',
        },
      ],
      'tags': ['Distopia', 'Política'],
      'tagColors': [Colors.redAccent, Colors.purpleAccent],
      'currentPage': 120,
      'totalPages': 328,
      'review': 'Uma obra-prima absoluta sobre vigilância e controle estatal.',
      'posts': <Map<String, dynamic>>[],
    },
    {
      'title': 'O Hobbit',
      'author': 'J.R.R. Tolkien',
      'originalYear': 1937,
      'rating': 4.5,
      'editions': [
        {
          'publisher': 'HarperCollins',
          'year': 2019,
          'cover': 'assets/images/hobbit1.jpg',
        },
        {
          'publisher': 'Martins Fontes',
          'year': 2012,
          'cover': 'assets/images/livro2_alt1.jpg',
        },
      ],
      'tags': ['Fantasia', 'Aventura'],
      'tagColors': [Colors.amber, Colors.blueAccent],
      'currentPage': 45,
      'totalPages': 310,
      'review': 'Uma jornada fantástica e leve pela Terra Média.',
      'posts': <Map<String, dynamic>>[],
    },
    {
      'title': 'Duna',
      'author': 'Frank Herbert',
      'originalYear': 1965,
      'rating': 4.8,
      'editions': [
        {
          'publisher': 'Aleph',
          'year': 2017,
          'cover': 'assets/images/duna1.jpg',
        },
        {
          'publisher': 'Aleph (Edição de Luxo)',
          'year': 2021,
          'cover': 'assets/images/dunadois.jpg',
        },
        {
          'publisher': 'Nova Fronteira',
          'year': 1984,
          'cover': 'assets/images/dunatres.jpg',
        },
      ],
      'tags': ['Ficção Científica', 'Aventura', 'Política'],
      'tagColors': [Colors.deepOrangeAccent, Colors.amber, Colors.purpleAccent],
      'currentPage': 210,
      'totalPages': 680,
      'review': 'Construção de mundo absurda e intrigas políticas brilhantes em Arrakis.',
      'posts': <Map<String, dynamic>>[],
    },
    {
      'title': 'Dom Casmurro',
      'author': 'Machado de Assis',
      'originalYear': 1899,
      'rating': 4.7,
      'editions': [
        {
          'publisher': 'Penguin-Companhia',
          'year': 2016,
          'cover': 'assets/images/domcasmurro1.jpg',
        },
        {
          'publisher': 'Antofágica',
          'year': 2019,
          'cover': 'assets/images/domcasmurrodois.jpg',
        },
        {
          'publisher': 'Principis',
          'year': 2019,
          'cover': 'assets/images/domcasmurrotres.jpg',
        },
      ],
      'tags': ['Clássico', 'Romance', 'Drama'],
      'tagColors': [Colors.tealAccent, Colors.pinkAccent, Colors.blueGrey],
      'currentPage': 95,
      'totalPages': 256,
      'review': 'A ironia de Machado torna impossível confiar 100% no narrador.',
      'posts': <Map<String, dynamic>>[],
    },
    {
      'title': 'O Nome do Vento',
      'author': 'Patrick Rothfuss',
      'originalYear': 2007,
      'rating': 4.9,
      'editions': [
        {
          'publisher': 'Arqueiro',
          'year': 2009,
          'cover': 'assets/images/onomedovento.jpg',
        },
        {
          'publisher': 'Arqueiro (Edição Especial)',
          'year': 2018,
          'cover': 'assets/images/nomedoventodois.jpg',
        },
        {
          'publisher': 'DAW Books',
          'year': 2007,
          'cover': 'assets/images/nomedoventotres.jpg',
        },
      ],
      'tags': ['Fantasia', 'Magia', 'Aventura'],
      'tagColors': [Colors.amber, Colors.indigoAccent, Colors.blueAccent],
      'currentPage': 340,
      'totalPages': 656,
      'review': 'A escrita é quase poética e o sistema de magia (Simpatia) faz muito sentido.',
      'posts': <Map<String, dynamic>>[],
    },
  ];
  
  void _updateBookDetails(int index, double newRating, String newReview) {
    setState(() {
      final book = _books[index];
      final posts = book['posts'] as List<Map<String, dynamic>>;

      final bool changed =
          book['rating'] != newRating || book['review'] != newReview;

      book['rating'] = newRating;
      book['review'] = newReview;

      final existing = posts.indexWhere((p) => p['type'] == 'review');

      if (existing == -1) {
        // First time: publish if there's a review text or the rating changed
        if (newReview.isNotEmpty || changed) {
          posts.insert(0, {
            'type': 'review',
            'page': null,
            'comment': newReview,
            'rating': newRating,
            'createdAt': DateTime.now(),
            'edited': false,
          });
        }
      } else if (changed) {
        // Already published: just update it and bring it to the top
        final post = posts.removeAt(existing);
        post['rating'] = newRating;
        post['comment'] = newReview;
        post['createdAt'] = DateTime.now();
        post['edited'] = true;
        posts.insert(0, post);
      }
    });
  }

  /// Adds a PAGE comment post to the profile feed.
  void _addBookPost(int index, String type, String comment, {int? page}) {
    setState(() {
      (_books[index]['posts'] as List<Map<String, dynamic>>).insert(0, {
        'type': type,
        'page': page,
        'comment': comment,
        'rating': _books[index]['rating'],
        'createdAt': DateTime.now(),
        'edited': false,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        books: _books,
        onUpdateBook: _updateBookDetails,
        onAddPost: _addBookPost,
      ),
      ProfileScreen(books: _books),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

class InteractiveStarRating extends StatefulWidget {
  final double rating;
  final Function(double) onRatingSelected;
  final double size;

  const InteractiveStarRating({
    super.key,
    required this.rating,
    required this.onRatingSelected,
    this.size = 20,
  });

  @override
  State<InteractiveStarRating> createState() => _InteractiveStarRatingState();
}

class _InteractiveStarRatingState extends State<InteractiveStarRating> {
  double? _hoverRating;

  /// Left half of a star = x.5 | right half = full star.
  double _ratingFromDx(double dx, int starNumber) {
    final double middle = widget.size / 2 + 1; // +1 = horizontal padding
    return dx < middle ? starNumber - 0.5 : starNumber.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final displayRating = _hoverRating ?? widget.rating;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starNumber = index + 1;
        IconData icon;

        if (displayRating >= starNumber) {
          icon = Icons.star;
        } else if (displayRating >= starNumber - 0.5) {
          icon = Icons.star_half;
        } else {
          icon = Icons.star_border;
        }

        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onHover: (event) => setState(() =>
              _hoverRating = _ratingFromDx(event.localPosition.dx, starNumber)),
          onExit: (_) => setState(() => _hoverRating = null),
          child: GestureDetector(
            onTapUp: (details) {
              widget.onRatingSelected(
                  _ratingFromDx(details.localPosition.dx, starNumber));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Icon(icon, color: Colors.amber, size: widget.size),
            ),
          ),
        );
      }),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> books;
  final void Function(int, double, String) onUpdateBook;
  final void Function(int, String, String, {int? page}) onAddPost;

  const HomeScreen({
    super.key,
    required this.books,
    required this.onUpdateBook,
    required this.onAddPost,
  });

  // ---------------------------------------------------------------------------
  // PENCIL: comment on a specific page (validated against the book's pages)
  // ---------------------------------------------------------------------------
  void _openPageCommentDialog(BuildContext context, int bookIndex) {
    final book = books[bookIndex];
    final int totalPages = book['totalPages'] as int;
    final commentController = TextEditingController();
    final pageController = TextEditingController(
      text: book['currentPage'].toString(),
    );
    String? pageError;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Text('Comentar sobre: ${book['title']}'),
              content: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Número da Página:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: pageController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) {
                          if (pageError != null) {
                            setDialogState(() => pageError = null);
                          }
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.black26,
                          helperText: 'Este livro tem $totalPages páginas',
                          errorText: pageError,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Seu comentário:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: commentController,
                        maxLines: 4,
                        maxLength: 3000,
                        decoration: InputDecoration(
                          hintText: 'O que achou nesta página?',
                          filled: true,
                          fillColor: Colors.black26,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    final page = int.tryParse(pageController.text.trim());
                    final comment = commentController.text.trim();

                    // Validation: page must exist in the book
                    if (page == null || page < 1) {
                      setDialogState(() => pageError = 'Informe um número de página válido');
                      return;
                    }
                    if (page > totalPages) {
                      setDialogState(() => pageError =
                          'Este livro tem apenas $totalPages páginas');
                      return;
                    }
                    if (comment.isEmpty) return;

                    onAddPost(bookIndex, 'page', comment, page: page);
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Comentário de página publicado no seu perfil!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: const Text('Publicar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // CARD TAP: book detail pop-up (covers by publisher, info, tags, review)
  // ---------------------------------------------------------------------------
  void _openBookDetailDialog(
    BuildContext context,
    int bookIndex, {
    double? pendingRating,
  }) {
    final book = books[bookIndex];
    final List editions = book['editions'] as List;
    final List tags = book['tags'] as List;
    final List tagColors = book['tagColors'] as List;

    int selectedEdition = 0;
    double selectedRating = pendingRating ?? (book['rating'] as double);
    final reviewController = TextEditingController(text: book['review']);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final edition = editions[selectedEdition] as Map<String, dynamic>;

            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              backgroundColor: const Color(0xFF1E1E1E),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760, maxHeight: 600),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------------- LEFT: cover + publisher selector -------
                      Expanded(
                        flex: 4,
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  edition['cover'],
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[850],
                                      width: double.infinity,
                                      child: const Center(
                                        child: Icon(Icons.book,
                                            size: 60, color: Colors.green),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text('Edições por editora',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              alignment: WrapAlignment.center,
                              children: List.generate(editions.length, (i) {
                                return ChoiceChip(
                                  label: Text(editions[i]['publisher'],
                                      style: const TextStyle(fontSize: 12)),
                                  selected: i == selectedEdition,
                                  selectedColor: Colors.green,
                                  onSelected: (_) =>
                                      setDialogState(() => selectedEdition = i),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),

                      // ---------------- RIGHT: info + review -------------------
                      Expanded(
                        flex: 5,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      book['title'],
                                      style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () => Navigator.pop(dialogContext),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              _infoRow('Autor', book['author']),
                              _infoRow('Editora', edition['publisher']),
                              _infoRow('Publicação original',
                                  book['originalYear'].toString()),
                              _infoRow('Publicado pela editora em',
                                  edition['year'].toString()),
                              const SizedBox(height: 12),

                              // Tags
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: List.generate(tags.length, (i) {
                                  final color = tagColors[i] as Color;
                                  return Chip(
                                    label: Text(tags[i],
                                        style: TextStyle(
                                            color: color, fontSize: 12)),
                                    backgroundColor: color.withOpacity(0.15),
                                    side: BorderSide(
                                        color: color.withOpacity(0.5)),
                                    visualDensity: VisualDensity.compact,
                                  );
                                }),
                              ),
                              const SizedBox(height: 14),

                              // Rating
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 12,
                                children: [
                                  InteractiveStarRating(
                                    rating: selectedRating,
                                    size: 28,
                                    onRatingSelected: (newRating) {
                                      setDialogState(
                                          () => selectedRating = newRating);
                                    },
                                  ),
                                  Text(
                                    'Sua nota: ${selectedRating.toStringAsFixed(1)}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.amber,
                                        fontSize: 15),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              // Review textbox (below everything)
                              const Text('Sua resenha do livro:',
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: reviewController,
                                maxLines: 5,
                                maxLength: 3000,
                                decoration: InputDecoration(
                                  hintText: 'Escreva o que achou do livro...',
                                  filled: true,
                                  fillColor: Colors.black26,
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  icon: const Icon(Icons.check),
                                  label: const Text('Salvar avaliação e resenha'),
                                  onPressed: () {
                                    final review = reviewController.text.trim();
                                    // Updates rating/review and creates or
                                    // refreshes the book's post in the feed.
                                    onUpdateBook(
                                        bookIndex, selectedRating, review);
                                    Navigator.pop(dialogContext);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Resenha salva e publicada no seu perfil!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.grey, fontSize: 14),
          children: [
            TextSpan(text: '$label: '),
            TextSpan(
              text: value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BookApp - Início & Sugestões')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('💡 Sugestões para você ler hoje',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: const Text(
                  'Dica: Clique no card para ver os detalhes e escrever sua resenha, nas estrelas para avaliar e no lápis para comentar uma página específica!',
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 24),
              const Text('📚 Sua Estante',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  final String cover =
                      (book['editions'] as List).first['cover'] as String;

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    clipBehavior: Clip.antiAlias,
                    // Tapping anywhere on the card opens the detail pop-up.
                    // The pencil and the stars handle their own taps, so they
                    // do NOT trigger this.
                    child: InkWell(
                      onTap: () => _openBookDetailDialog(context, index),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.asset(
                                cover,
                                width: 40,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.book,
                                      color: Colors.green, size: 40);
                                },
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(book['title'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16)),
                                  const SizedBox(height: 4),
                                  Text(
                                      '${book['author']} • Pág: ${book['currentPage']}/${book['totalPages']}',
                                      style: const TextStyle(color: Colors.grey)),
                                  Text('Nota: ⭐ ${book['rating']}',
                                      style: const TextStyle(
                                          color: Colors.amber, fontSize: 13)),
                                ],
                              ),
                            ),
                            // Pencil: comment on a specific page
                            IconButton(
                              icon: const Icon(Icons.edit,
                                  color: Colors.green, size: 20),
                              tooltip: 'Comentar em página específica',
                              onPressed: () =>
                                  _openPageCommentDialog(context, index),
                            ),
                            const SizedBox(width: 4),
                            // Stars: quick rating (opens detail with new rating)
                            InteractiveStarRating(
                              rating: book['rating'],
                              onRatingSelected: (newRating) {
                                _openBookDetailDialog(
                                  context,
                                  index,
                                  pendingRating: newRating,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum FeedOrder { recent, oldest, bestRated }

class ProfileScreen extends StatefulWidget {
  final List<Map<String, dynamic>> books;

  const ProfileScreen({super.key, required this.books});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  FeedOrder _order = FeedOrder.recent;

  String _formatTime(DateTime t) {
    final diff = DateTime.now().difference(t);
    if (diff.inSeconds < 60) return 'Agora mesmo';
    if (diff.inMinutes < 60) return 'há ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'há ${diff.inHours} h';
    return '${t.day.toString().padLeft(2, '0')}/'
        '${t.month.toString().padLeft(2, '0')}/${t.year}';
  }

  List<Map<String, dynamic>> _buildSortedPosts() {
    final List<Map<String, dynamic>> allPosts = [];
    for (final book in widget.books) {
      for (final post in (book['posts'] as List)) {
        allPosts.add({
          'bookTitle': book['title'],
          ...Map<String, dynamic>.from(post),
        });
      }
    }

    int byDateDesc(Map<String, dynamic> a, Map<String, dynamic> b) =>
        (b['createdAt'] as DateTime).compareTo(a['createdAt'] as DateTime);

    switch (_order) {
      case FeedOrder.recent:
        allPosts.sort(byDateDesc);
        break;
      case FeedOrder.oldest:
        allPosts.sort((a, b) => byDateDesc(b, a));
        break;
      case FeedOrder.bestRated:
        // Highest rating first; ties -> most recent first
        allPosts.sort((a, b) {
          final r = (b['rating'] as num).compareTo(a['rating'] as num);
          return r != 0 ? r : byDateDesc(a, b);
        });
        break;
    }
    return allPosts;
  }

  Widget _orderChip(String label, IconData icon, FeedOrder value) {
    return ChoiceChip(
      avatar: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      selected: _order == value,
      selectedColor: Colors.green,
      onSelected: (_) => setState(() => _order = value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final books = widget.books;
    final allPosts = _buildSortedPosts();

    return Scaffold(
      appBar: AppBar(title: const Text('Meu Perfil & Feed')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, size: 35, color: Colors.white),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('miyeoncrvg',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('larpando leitura',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('📝 Feed de Resenhas e Páginas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            // ---- Order / filter options ----
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                _orderChip('Mais recentes', Icons.schedule, FeedOrder.recent),
                _orderChip('Mais antigas', Icons.history, FeedOrder.oldest),
                _orderChip('Melhores avaliados', Icons.star, FeedOrder.bestRated),
              ],
            ),
            const SizedBox(height: 8),

            Expanded(
              child: allPosts.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhuma publicação ainda.\nClique em um livro para escrever uma resenha\nou use o lápis para comentar uma página!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: allPosts.length,
                      itemBuilder: (context, index) =>
                          _buildPostCard(allPosts[index]),
                    ),
            ),
            const SizedBox(height: 20),
            const Text('⭐ Suas Avaliações Gerais',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final item = books[index];
                  return Container(
                    width: 220,
                    margin: const EdgeInsets.only(right: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['title'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 15),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 4),
                            Text('Nota: ⭐ ${item['rating']}',
                                style: const TextStyle(color: Colors.amber)),
                            const SizedBox(height: 6),
                            Text(
                              item['review'].toString().isEmpty
                                  ? 'Sem resenha geral.'
                                  : '"${item['review']}"',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Full-book review (blue) vs. page comment (green) look different.
  Widget _buildPostCard(Map<String, dynamic> post) {
    final bool isPage = post['type'] == 'page';
    final bool edited = post['edited'] == true;
    final Color accent = isPage ? Colors.green : Colors.lightBlueAccent;
    final IconData icon = isPage ? Icons.edit_note : Icons.rate_review;
    final String badge = isPage ? 'Página ${post['page']}' : 'Resenha do livro';
    final String action = isPage ? 'comentou em' : 'avaliou';
    final String comment = (post['comment'] as String);
    final String time = _formatTime(post['createdAt'] as DateTime);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: accent.withOpacity(0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Leitor Ávido $action "${post['bookTitle']}"',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: accent),
                  ),
                ),
                Text('⭐ ${(post['rating'] as num).toStringAsFixed(1)}',
                    style: const TextStyle(
                        color: Colors.amber, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(badge,
                      style: TextStyle(
                          color: accent,
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 8),
                Text(edited ? 'Atualizado • $time' : time,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            comment.isEmpty
                ? const Text('Apenas avaliação por estrelas.',
                    style: TextStyle(
                        fontStyle: FontStyle.italic, color: Colors.grey))
                : Text('"$comment"',
                    style: const TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}
