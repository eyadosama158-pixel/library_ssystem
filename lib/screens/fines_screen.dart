import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/fine.dart';

class FinesScreen extends StatelessWidget {
  const FinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: state.fines.isEmpty
            ? const Center(
                child: Text(
                  'No fines yet. Overdue loans will generate fines.',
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
                itemCount: state.fines.length,
                itemBuilder: (context, index) {
                  final Fine fine = state.fines[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${fine.amount.toStringAsFixed(2)} EGP',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Fine #${fine.id}'),
                          Text(
                            'Loan: ${fine.loanId}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            fine.status == FineStatus.paid
                                ? 'Paid'
                                : 'Pending',
                            style: TextStyle(
                              color: fine.status == FineStatus.paid
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (fine.status == FineStatus.pending) ...[
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  state.markFinePaid(fine.id);
                                },
                                child: const Text('Mark Paid'),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
