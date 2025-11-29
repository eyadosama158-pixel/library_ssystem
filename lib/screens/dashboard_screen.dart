import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../providers/auth_state.dart';
import 'books_screen.dart';
import 'members_screen.dart';
import 'loans_screen.dart';
import 'fines_screen.dart';
import 'categories_screen.dart';
import 'auth/login_screen.dart';
import '../widgets/app_search_delegate.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Provider.of<LibraryState>(context, listen: false).initialize();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);
    final auth = Provider.of<AuthState>(context);
    final pages = [
      BooksScreen(),
      CategoriesScreen(),
      MembersScreen(),
      LoansScreen(),
      FinesScreen(),
    ];
    final titles = [
      'Books',
      'Categories',
      'Members',
      'Loans',
      'Fines',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            auth.logout();
            Navigator.of(context).pushAndRemoveUntil(
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const LoginScreen(),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
              ),
              (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: AppSearchDelegate(state, initialIndex: _index),
              );
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: state.toggleTheme,
            icon: Icon(
              state.themeMode == ThemeMode.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: 'Books',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_rounded),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_rounded),
            label: 'Members',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_turned_in_rounded),
            label: 'Loans',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payments_rounded),
            label: 'Fines',
          ),
        ],
      ),
    );
  }
}
