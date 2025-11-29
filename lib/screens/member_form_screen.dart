import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_state.dart';
import '../models/member.dart';

class MemberFormScreen extends StatefulWidget {
  final Member? member;
  const MemberFormScreen({super.key, this.member});

  @override
  State<MemberFormScreen> createState() => _MemberFormScreenState();
}

class _MemberFormScreenState extends State<MemberFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _addressCtrl;

  @override
  void initState() {
    super.initState();
    final m = widget.member;
    _nameCtrl = TextEditingController(text: m?.name ?? '');
    _emailCtrl = TextEditingController(text: m?.email ?? '');
    _phoneCtrl = TextEditingController(text: m?.phoneNumber ?? '');
    _addressCtrl = TextEditingController(text: m?.address ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LibraryState>(context);
    final isEdit = widget.member != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Member' : 'Add Member'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
                readOnly: isEdit,
                style: TextStyle(color: isEdit ? Colors.grey : null),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressCtrl,
                decoration: const InputDecoration(labelText: 'Address'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final name = _nameCtrl.text.trim();
                  final email = _emailCtrl.text.trim();
                  final phone = _phoneCtrl.text.trim();
                  final address = _addressCtrl.text.trim();

                  if (isEdit) {
                    final m = widget.member!;
                    final updated = Member(
                      id: m.id,
                      name: name,
                      email: email,
                      phoneNumber: phone,
                      address: address,
                      membershipDate: m.membershipDate,
                      status: m.status,
                    );
                    state.updateMember(updated);
                  } else {
                    state.createMember(
                      name: name,
                      email: email,
                      phone: phone,
                      address: address,
                    );
                  }
                  Navigator.of(context).pop();
                },
                child: Text(isEdit ? 'Save Changes' : 'Add Member'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
