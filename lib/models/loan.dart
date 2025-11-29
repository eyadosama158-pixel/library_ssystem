enum LoanStatus { borrowed, returned, overdue }

class Loan {
  final int id;
  final int bookId;
  final int memberId;
  final DateTime loanDate;
  final DateTime dueDate;
  DateTime? returnDate;
  LoanStatus status;

  Loan({
    required this.id,
    required this.bookId,
    required this.memberId,
    required this.loanDate,
    required this.dueDate,
    this.returnDate,
    required this.status,
  });
}
