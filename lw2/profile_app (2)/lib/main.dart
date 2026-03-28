import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ─────────────────────────────────────────────
// ЗАДАНИЕ 2: MyApp на StatefulWidget для темы
// ─────────────────────────────────────────────
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Мой профиль',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        brightness: Brightness.dark,
      ),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      // ЗАДАНИЕ 3: главный экран с вкладками
      home: MainScreen(onToggleTheme: _toggleTheme, isDark: _isDark),
    );
  }
}

// ─────────────────────────────────────────────
// ЗАДАНИЕ 3: Главный экран с BottomNavigationBar
// ─────────────────────────────────────────────
class MainScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const MainScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      ProfileScreen(
        onToggleTheme: widget.onToggleTheme,
        isDark: widget.isDark,
      ),
      const GalleryScreen(),
      const ContactsScreen(),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Профиль',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Галерея',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: 'Контакты',
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ЭКРАН 1: Профиль (Задания 1, 2, 4, 5 из лабы)
// ─────────────────────────────────────────────
class ProfileScreen extends StatefulWidget {
  final VoidCallback? onToggleTheme;
  final bool isDark;

  const ProfileScreen({
    super.key,
    this.onToggleTheme,
    this.isDark = false,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _likes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой профиль'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          // ЗАДАНИЕ 2: переключение темы
          IconButton(
            icon: Icon(
              widget.isDark ? Icons.brightness_7 : Icons.brightness_2,
            ),
            onPressed: widget.onToggleTheme,
            tooltip: 'Переключить тему',
          ),
          // Навигация на экран "О приложении"
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // ── Аватар ──
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.teal,
                child: const Text(
                  'ЧД',
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Имя (ЗАДАНИЕ 1: свои данные) ──
              const Text(
                'Чингиз Дансарунов',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Backend Developer · Go / Docker / PostgreSQL',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // ── Информационные карточки ──
              Card(
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.email, color: Colors.teal),
                      title: Text('Email'),
                      subtitle: Text('dansarunovchimit@gmail.com'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.green),
                      title: Text('Телефон'),
                      subtitle: Text('+7 (700) 123-45-67'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.location_on, color: Colors.red),
                      title: Text('Город'),
                      subtitle: Text('Новосибирск, Россия'),
                    ),
                    Divider(height: 1),
                    // ЗАДАНИЕ 1: дополнительная карточка
                    ListTile(
                      leading: Icon(Icons.code, color: Colors.purple),
                      title: Text('GitHub'),
                      subtitle: Text('github.com/ApolloBeauty'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Интересы ──
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Интересы',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  Chip(
                    avatar: Icon(Icons.terminal, size: 18),
                    label: Text('Go'),
                  ),
                  Chip(
                    avatar: Icon(Icons.cloud, size: 18),
                    label: Text('Docker'),
                  ),
                  Chip(
                    avatar: Icon(Icons.storage, size: 18),
                    label: Text('PostgreSQL'),
                  ),
                  Chip(
                    avatar: Icon(Icons.hub, size: 18),
                    label: Text('1С'),
                  ),
                  Chip(
                    avatar: Icon(Icons.compare_arrows, size: 18),
                    label: Text('Python'),
                  ),
                  Chip(
                    avatar: Icon(Icons.settings_ethernet, size: 18),
                    label: Text('Dota2'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── Кнопки ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _likes++;
                      });
                    },
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    label: Text('Нравится ($_likes)'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Сообщение отправлено!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    icon: const Icon(Icons.message),
                    label: const Text('Написать'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ЭКРАН 2: Галерея (Задание 3)
// ─────────────────────────────────────────────
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  static const List<String> _imageUrls = [
    'https://picsum.photos/seed/go/300/300',
    'https://picsum.photos/seed/docker/300/300',
    'https://picsum.photos/seed/postgres/300/300',
    'https://picsum.photos/seed/kafka/300/300',
    'https://picsum.photos/seed/almaty/300/300',
    'https://picsum.photos/seed/code1/300/300',
    'https://picsum.photos/seed/code2/300/300',
    'https://picsum.photos/seed/server/300/300',
    'https://picsum.photos/seed/cloud/300/300',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Галерея'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        automaticallyImplyLeading: false,
      ),
      body: GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        padding: const EdgeInsets.all(4),
        children: _imageUrls.map((url) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              url,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ЭКРАН 3: Контакты (Задание 3)
// ─────────────────────────────────────────────
class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  static const List<Map<String, String>> _contacts = [
    {
      'name': 'Михаил Раков',
      'phone': '+7 (700) 111-22-33',
      'role': 'Frontend Developer'
    },
    {
      'name': 'Александр Костылев',
      'phone': '+7 (701) 222-33-44',
      'role': 'UI/UX Designer'
    },
    {
      'name': 'Руслан Сабуров',
      'phone': '+7 (702) 333-44-55',
      'role': 'DevOps Engineer'
    },
    {
      'name': 'Артур Патлатый',
      'phone': '+7 (705) 444-55-66',
      'role': 'Team Lead'
    },
    {
      'name': 'Дмитрий Свечка',
      'phone': '+7 (707) 555-66-77',
      'role': 'Backend Developer'
    },
    {
      'name': 'Арсен Якутов',
      'phone': '+7 (708) 666-77-88',
      'role': 'QA Engineer'
    },
    {
      'name': 'Семен Маликов',
      'phone': '+7 (747) 777-88-99',
      'role': 'Product Manager'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        itemCount: _contacts.length,
        itemBuilder: (context, index) {
          final contact = _contacts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal,
                child: Text(
                  contact['name']![0],
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(contact['name']!),
              subtitle: Text('${contact['role']}\n${contact['phone']}'),
              isThreeLine: true,
              trailing: IconButton(
                icon: const Icon(Icons.message_outlined, color: Colors.teal),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text('Сообщение для ${contact['name']} отправлено!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ЭКРАН: О приложении
// ─────────────────────────────────────────────
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('О приложении'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile App',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Версия 1.0.0',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            const Text(
              'Учебное приложение, созданное в рамках лабораторной работы по Flutter.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              'Использованные виджеты:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...[
              'Scaffold & AppBar',
              'Column & Row',
              'Card & ListTile',
              'CircleAvatar',
              'Chip & Wrap',
              'ElevatedButton',
              'SnackBar',
              'Navigator',
              'GridView.count',
              'ListView.builder',
              'BottomNavigationBar',
            ].map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle,
                          size: 18, color: Colors.teal),
                      const SizedBox(width: 8),
                      Text(item, style: const TextStyle(fontSize: 15)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
