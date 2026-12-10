import 'package:flutter/material.dart';

import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab L3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
      home: const RegisterPage(),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();

  int _count = 0;

  @override
  void dispose() {
    for (final controller in [_name, _id, _email, _year]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.text.trim();
    final id = _id.text.trim();
    setState(() => _count++);

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Registered: $name ($id)')),
      );

    for (final controller in [_name, _id, _email, _year]) {
      controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L3 · 67121475')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                textInputAction: TextInputAction.next,
                validator: validateName,
              ),
              TextFormField(
                controller: _id,
                decoration: const InputDecoration(labelText: 'Student ID'),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: validateStudentId,
              ),
              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: validateEmail,
              ),
              TextFormField(
                controller: _year,
                decoration: const InputDecoration(labelText: 'Year'),
                keyboardType: TextInputType.number,
                validator: validateYear,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _register,
                child: const Text('Register'),
              ),
              const SizedBox(height: 16),
              Text('Registered: $_count'),
            ],
          ),
        ),
      ),
    );
  }
}