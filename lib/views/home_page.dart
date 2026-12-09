import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/task.dart';
import 'todo_page.dart';
import 'movies_page.dart';

class HomePage extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;

  const HomePage({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Task> tasks = [];

  // Navigation
  void openPage(Widget page, {bool fromDrawer = true}) {
    if (fromDrawer) {
      Navigator.pop(context);
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF180E19),

      // Barre supérieure
      appBar: AppBar(
        title: const Text('MovieTask'),
        backgroundColor: const Color(0xFF9D174D),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // Menu latéral
      drawer: Drawer(
        backgroundColor: const Color(0xFF180E19),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.user.name),
              accountEmail: Text(widget.user.email),
              decoration: const BoxDecoration(
                color: Color(0xFF9D174D),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: const Color(0xFFFCE7F3),
                child: Text(
                  widget.user.getInitials(),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9D174D),
                  ),
                ),
              ),
            ),

            // Accueil
            ListTile(
              leading: const Icon(
                Icons.home,
                color: Color(0xFFF472B6),
              ),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),

            // To-do List
            ListTile(
              leading: const Icon(
                Icons.checklist,
                color: Color(0xFFF472B6),
              ),
              title: const Text('To-do List'),
              onTap: () => openPage(
                TodoPage(tasks: tasks),
              ),
            ),

            // Movies
            ListTile(
              leading: const Icon(
                Icons.movie,
                color: Color(0xFFF472B6),
              ),
              title: const Text('Movies'),
              onTap: () => openPage(
                const MoviesPage(),
              ),
            ),

            const Divider(),

            // Déconnexion
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.redAccent,
              ),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.redAccent),
              ),
              onTap: () {
                Navigator.pop(context);
                widget.onLogout();
              },
            ),
          ],
        ),
      ),

      // Contenu de la page d'accueil
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 20),

          const Icon(
            Icons.movie_creation_outlined,
            size: 75,
            color: Color(0xFFF472B6),
          ),

          const SizedBox(height: 20),

          Text(
            'Bienvenue ${widget.user.name} !',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Organize. Achieve. Enjoy.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFF9A8D4),
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 40),

          // Carte To-do List
          Card(
            color: const Color(0xFFBE185D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(25),
              leading: const Icon(
                Icons.checklist,
                size: 40,
                color: Colors.white,
              ),
              title: const Text(
                'My Tasks',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'Organize your day',
                style: TextStyle(color: Colors.white70),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
              ),
              onTap: () => openPage(
                TodoPage(tasks: tasks),
                fromDrawer: false,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Carte Movies
          Card(
            color: const Color(0xFF2D1B2C),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(25),
              leading: const Icon(
                Icons.movie,
                color: Color(0xFFF472B6),
                size: 40,
              ),
              title: const Text(
                'Discover Movies',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'Enjoy your free time',
                style: TextStyle(color: Color(0xFFF9A8D4)),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFFF472B6),
              ),
              onTap: () => openPage(
                const MoviesPage(),
                fromDrawer: false,
              ),
            ),
          ),

          const SizedBox(height: 40),

          const Text(
            'Plan your day. Enjoy your movies.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFF9A8D4),
              fontStyle: FontStyle.italic,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}