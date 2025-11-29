import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/book.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../screens/book_details_screen.dart';
import '../screens/member_form_screen.dart'; // For viewing member details if no separate screen
// import '../screens/loan_details_screen.dart'; // If exists

class AppSearchDelegate extends SearchDelegate {
  final LibraryState state;
  final int initialIndex;

  AppSearchDelegate(this.state, {this.initialIndex = 0});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    final q = query.toLowerCase();
    
    // Filter based on initialIndex (tab) or show all if generic
    // 0: Books, 1: Members, 2: Loans, 3: Fines
    
    List<Widget> results = [];

    if (initialIndex == 0 || query.isEmpty) {
      final books = state.books.where((b) {
        return b.title.toLowerCase().contains(q) ||
               state.findAuthor(b.authorId)?.fullName.toLowerCase().contains(q) == true;
      }).toList();
      
      if (books.isNotEmpty) {
        results.add(_buildHeader('Books'));
        results.addAll(books.map((b) => ListTile(
          leading: const Icon(Icons.book),
          title: Text(b.title),
          subtitle: Text(state.findAuthor(b.authorId)?.fullName ?? 'Unknown Author'),
          onTap: () {
            close(context, null);
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => BookDetailsScreen(book: b)),
            );
          },
        )));
      }
    }

    if (initialIndex == 1 || query.isEmpty) {
      final members = state.members.where((m) {
        return m.name.toLowerCase().contains(q) || m.email.toLowerCase().contains(q);
      }).toList();

      if (members.isNotEmpty) {
        results.add(_buildHeader('Members'));
        results.addAll(members.map((m) => ListTile(
          leading: const Icon(Icons.person),
          title: Text(m.name),
          subtitle: Text(m.email),
          onTap: () {
            close(context, null);
             Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => MemberFormScreen(member: m)),
            );
          },
        )));
      }
    }
    
    if (initialIndex == 2 || query.isEmpty) {
       final loans = state.loans.where((l) {
        return l.id.toString().contains(q);
      }).toList();

      if (loans.isNotEmpty) {
        results.add(_buildHeader('Loans'));
        results.addAll(loans.map((l) => ListTile(
          leading: const Icon(Icons.assignment),
          title: Text('Loan #${l.id}'),
          subtitle: Text('Due: ${l.dueDate.toString().split(' ')[0]}'),
          onTap: () {
            // Navigate to loan details if available, or just close
            close(context, null);
          },
        )));
      }
    }

    if (results.isEmpty) {
      return const Center(child: Text('No results found'));
    }

    return ListView(children: results);
  }

  Widget _buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
      ),
    );
  }
}
