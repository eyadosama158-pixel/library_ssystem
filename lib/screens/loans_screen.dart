import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/loan.dart';
import '../theme/app_theme.dart';
import 'loan_form_screen.dart';

class LoansScreen extends StatelessWidget {
  const LoansScreen({super.key});

  Color _statusColor(LoanStatus status) {
    switch (status) {
      case LoanStatus.borrowed:
        return AppTheme.primaryLight;
      case LoanStatus.returned:
        return Colors.green.shade600; // Emerald
      case LoanStatus.overdue:
        return Colors.red.shade400; // Rose
    }
  }

  String _statusText(LoanStatus status) {
    switch (status) {
      case LoanStatus.borrowed:
        return 'Borrowed';
      case LoanStatus.returned:
        return 'Returned';
      case LoanStatus.overdue:
        return 'Overdue';
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: state.loans.isEmpty
            ? const Center(
                child: Text(
                  'No loans yet. Use the + button to borrow a book.',
                  textAlign: TextAlign.center,
                ),
              )
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  childAspectRatio: 1.0,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: state.loans.length,
                itemBuilder: (context, index) {
                  final loan = state.loans[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _statusText(loan.status),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _statusColor(loan.status),
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Loan #${loan.id}'),
                          const SizedBox(height: 4),
                          Text(
                            'Due: ${loan.dueDate.toLocal().toString().split(' ').first}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                          if (loan.status == LoanStatus.borrowed)
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  state.returnLoan(loan.id);
                                },
                                child: const Text('Return'),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const LoanFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
