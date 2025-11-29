import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/book.dart';
import '../models/member.dart';

class LoanFormScreen extends StatefulWidget {
  const LoanFormScreen({super.key});

  @override
  State<LoanFormScreen> createState() => _LoanFormScreenState();
}

class _LoanFormScreenState extends State<LoanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  int? _memberId;
  int? _bookId;
  final _daysCtrl = TextEditingController(text: '7');

  @override
  void dispose() {
    _daysCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);
    final members = state.members;
    final books = state.books.where((b) => b.availableCopies > 0).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Borrow Book'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<int>(
                value: _memberId,
                items: members
                    .map(
                      (Member m) => DropdownMenuItem(
                        value: m.id,
                        child: Text(m.name),
                      ),
                    )
                    .toList(),
                decoration: const InputDecoration(labelText: 'Member'),
                onChanged: (val) => setState(() => _memberId = val),
                validator: (v) => v == null ? 'Select member' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: _bookId,
                items: books
                    .map(
                      (Book b) => DropdownMenuItem(
                        value: b.id,
                        child:
                            Text('${b.title} (${b.availableCopies} available)'),
                      ),
                    )
                    .toList(),
                decoration: const InputDecoration(labelText: 'Book'),
                onChanged: (val) => setState(() => _bookId = val),
                validator: (v) => v == null ? 'Select book' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _daysCtrl,
                decoration:
                    const InputDecoration(labelText: 'Days to borrow'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final days = int.tryParse(_daysCtrl.text) ?? 7;
                  state.createLoan(
                    memberId: _memberId!,
                    bookId: _bookId!,
                    days: days,
                  );
                  Navigator.of(context).pop();
                },
                child: const Text('Confirm'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
