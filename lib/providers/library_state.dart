import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/book.dart';
import '../models/category.dart';
import '../models/author.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../models/fine.dart';

class LibraryState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  ThemeData get lightTheme => AppTheme.lightTheme;
  ThemeData get darkTheme => AppTheme.darkTheme;

  final List<Book> books = [];
  final List<Category> categories = [];
  final List<Author> authors = [];
  final List<Member> members = [];
  final List<Loan> loans = [];
  final List<Fine> fines = [];

  bool _initialized = false;

  int _nextBookId = 100;
  int _nextMemberId = 100;
  int _nextLoanId = 100;
  int _nextFineId = 100;
  int _nextAuthorId = 100;

  void initialize() {
    if (_initialized) return;
    categories.addAll(mockCategories);
    authors.addAll(mockAuthors);
    books.addAll(mockBooks);
    members.addAll(mockMembers);
    loans.addAll(mockLoans);
    fines.addAll(mockFines);
    _initialized = true;
  }

  // Books
  void createBook({
    required String title,
    required double price,
    required int year,
    required int totalCopies,
    required int authorId,
    required int categoryId,
    String? imageUrl,
  }) {
    final book = Book(
      id: _nextBookId++,
      title: title,
      price: price,
      publicationYear: year,
      availableCopies: totalCopies,
      totalCopies: totalCopies,
      authorId: authorId,
      categoryId: categoryId,
      imageUrl: imageUrl,
    );
    books.add(book);
    notifyListeners();
  }

  void updateBook(Book updated) {
    final index = books.indexWhere((b) => b.id == updated.id);
    if (index != -1) {
      books[index] = updated;
      notifyListeners();
    }
  }

  void deleteBook(int id) {
    books.removeWhere((b) => b.id == id);
    notifyListeners();
  }

  Author? findAuthor(int id) =>
      authors.firstWhere((a) => a.id == id, orElse: () => Author(id: 0, firstName: 'Unknown', lastName: ''));

  int getOrCreateAuthor(String firstName, String lastName) {
    final existing = authors.firstWhere(
      (a) =>
          a.firstName.toLowerCase() == firstName.toLowerCase() &&
          a.lastName.toLowerCase() == lastName.toLowerCase(),
      orElse: () => Author(id: -1, firstName: '', lastName: ''),
    );

    if (existing.id != -1) {
      return existing.id;
    }

    final newAuthor = Author(
      id: _nextAuthorId++,
      firstName: firstName,
      lastName: lastName,
    );
    authors.add(newAuthor);
    notifyListeners();
    return newAuthor.id;
  }

  Category? findCategory(int id) =>
      categories.firstWhere((c) => c.id == id, orElse: () => Category(id: 0, title: 'Unknown', description: ''));

  // Members
  void createMember({
    required String name,
    required String email,
    required String phone,
    required String address,
  }) {
    final member = Member(
      id: _nextMemberId++,
      name: name,
      email: email,
      phoneNumber: phone,
      address: address,
      membershipDate: DateTime.now(),
      status: MemberStatus.active,
    );
    members.add(member);
    notifyListeners();
  }

  void updateMember(Member updated) {
    final index = members.indexWhere((m) => m.id == updated.id);
    if (index != -1) {
      members[index] = updated;
      notifyListeners();
    }
  }

  void deleteMember(int id) {
    members.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  // Loans & Fines
  void createLoan({
    required int memberId,
    required int bookId,
    required int days,
  }) {
    final bookIndex = books.indexWhere((b) => b.id == bookId);
    if (bookIndex == -1) return;
    final book = books[bookIndex];
    if (book.availableCopies <= 0) return;

    final now = DateTime.now();
    final due = now.add(Duration(days: days));
    final loan = Loan(
      id: _nextLoanId++,
      bookId: bookId,
      memberId: memberId,
      loanDate: now,
      dueDate: due,
      status: LoanStatus.borrowed,
    );
    loans.add(loan);
    books[bookIndex] = book.copyWith(availableCopies: book.availableCopies - 1);
    notifyListeners();
  }

  void returnLoan(int loanId) {
    final index = loans.indexWhere((l) => l.id == loanId);
    if (index == -1) return;
    final loan = loans[index];
    if (loan.status == LoanStatus.returned) return;

    final now = DateTime.now();
    loan.returnDate = now;

    final bookIndex = books.indexWhere((b) => b.id == loan.bookId);
    if (bookIndex != -1) {
      final book = books[bookIndex];
      books[bookIndex] =
          book.copyWith(availableCopies: book.availableCopies + 1);
    }

    if (now.isAfter(loan.dueDate)) {
      loan.status = LoanStatus.overdue;
      final daysLate = now.difference(loan.dueDate).inDays;
      final amount = (daysLate <= 0 ? 0.0 : daysLate * 10.0);
      if (amount > 0) {
        fines.add(Fine(
          id: _nextFineId++,
          loanId: loan.id,
          amount: amount,
          issuedDate: now,
          status: FineStatus.pending,
        ));
      }
    } else {
      loan.status = LoanStatus.returned;
    }

    notifyListeners();
  }

  void markFinePaid(int fineId) {
    final index = fines.indexWhere((f) => f.id == fineId);
    if (index == -1) return;
    final fine = fines[index];
    fines[index] = Fine(
      id: fine.id,
      loanId: fine.loanId,
      amount: fine.amount,
      issuedDate: fine.issuedDate,
      paidDate: DateTime.now(),
      status: FineStatus.paid,
    );
    notifyListeners();
  }
}
