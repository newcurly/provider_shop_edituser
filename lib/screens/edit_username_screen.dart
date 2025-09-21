import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_edituser/providers/user_profile_provider.dart';

class UsernameEditScreen extends StatefulWidget {
  static const routeName = '/edit-user';
  const UsernameEditScreen({super.key});
  @override
  State<UsernameEditScreen> createState() => _UsernameEditScreenState();
}

class _UsernameEditScreenState extends State<UsernameEditScreen> {
  late final TextEditingController _username;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _username = TextEditingController(
      text: context.read<UserProfileProvider>().username,
    );
  }

  @override
  void dispose() {
    _username.dispose();
    super.dispose();
  }

  void _saveForm() {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    
    context.read<UserProfileProvider>().changeUsername(_username.text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เปลี่ยนชื่อผู้ใช้')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _username,
                decoration: const InputDecoration(labelText: 'ชื่อผู้ใช้ใหม่'),
                validator: (value) {
                  if (value!.isEmpty) return 'กรุณาป้อนชื่อผู้ใช้';
                  return null;
                },
                onFieldSubmitted: (_) => _saveForm(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('บันทึก'),
                  onPressed: _saveForm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}