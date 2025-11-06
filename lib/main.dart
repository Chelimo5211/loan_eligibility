import 'package:flutter/material.dart';

void main() => runApp(LoanApp());

class LoanApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InterCity Loans',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// WELCOME PAGE WITH FADE ANIMATION
class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: Duration(seconds: 2), vsync: this);
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: FadeTransition(
        opacity: _fadeIn,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.account_balance_wallet, size: 110, color: Colors.indigo),
                SizedBox(height: 28),
                Text(
                  'Welcome to InterCity Loans',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 14),
                Text(
                  'Check your loan eligibility in seconds!',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 36),
                ElevatedButton(
                  onPressed: _goToLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: EdgeInsets.symmetric(horizontal: 44, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text('Continue', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// LOGIN PAGE
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

// Simple in-memory user store for demo (username -> password)
final Map<String, String> _registeredUsers = {};

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    String user = _usernameController.text.trim();
    String pass = _passwordController.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please enter username and password')));
      return;
    }

    // simple check against in-memory store (if empty, allow any login for demo)
    if (_registeredUsers.isNotEmpty) {
      if (!_registeredUsers.containsKey(user) || _registeredUsers[user] != pass) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid credentials')));
        return;
      }
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoanFormPage(title: 'Loan Checker')));
  }

  void _goToSignUp() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SignUpPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'Username', border: OutlineInputBorder()),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _login, child: Text('Login')),
            TextButton(onPressed: _goToSignUp, child: Text('New member? Sign Up')),
          ]),
        ),
      ),
    );
  }
}

// SIGN-UP PAGE
class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _register() {
    String user = _usernameController.text.trim();
    String pass = _passwordController.text.trim();
    String confirm = _confirmController.text.trim();

    if (user.isEmpty || pass.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please fill in all fields')));
      return;
    }
    if (pass != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Passwords do not match')));
      return;
    }
    if (pass.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password should be at least 6 characters')));
      return;
    }
    // store in-memory (demo only)
    _registeredUsers[user] = pass;

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered successfully')));
    Future.delayed(Duration(milliseconds: 800), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'Choose Username', border: OutlineInputBorder()),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Create Password', border: OutlineInputBorder()),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _confirmController,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Re-enter Password', border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: Text('Register')),
          ]),
        ),
      ),
    );
  }
}

// LOAN FORM PAGE
class LoanFormPage extends StatefulWidget {
  final String title;
  LoanFormPage({required this.title});

  @override
  _LoanFormPageState createState() => _LoanFormPageState();
}

class _LoanFormPageState extends State<LoanFormPage> {
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  double _salary = 0;
  int _years = 0;
  String _result = '';

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    super.dispose();
  }

  void _checkEligibility() {
    String name = _nameController.text.trim();
    String id = _idController.text.trim();

    if (name.isEmpty || id.isEmpty) {
      setState(() => _result = 'Please fill in all fields.');
      return;
    }
    if (id.length != 6 || int.tryParse(id) == null) {
      setState(() => _result = '⚠️ ID must be 6 digits only.');
      return;
    }
    if (_salary >= 30000 && _years >= 2) {
      setState(() => _result = 'Hi $name, ✅ you qualify for a loan!');
    } else {
      setState(() => _result = 'Hi $name, ❌ sorry you are not eligible.');
    }
  }

  Widget _styledTextField(String label, TextEditingController controller, TextInputType type, {int? maxLength}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: 320,
        child: TextField(
          controller: controller,
          keyboardType: type,
          maxLength: maxLength,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.indigo),
            filled: true,
            fillColor: Colors.indigo.shade50,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.indigo, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            counterText: '',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
            },
          )
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            _styledTextField('Full Name', _nameController, TextInputType.name),
            _styledTextField('ID Number (6 digits)', _idController, TextInputType.number, maxLength: 6),
            SizedBox(height: 8),
            SizedBox(
              width: 320,
              child: DropdownButtonFormField<double>(
                value: _salary,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Select Salary'),
                items: [0, 20000, 30000, 40000, 50000]
                    .map((v) => DropdownMenuItem(value: v.toDouble(), child: Text('Ksh ${v.toString()}')))
                    .toList(),
                onChanged: (val) => setState(() => _salary = val ?? 0),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: 320,
              child: DropdownButtonFormField<int>(
                value: _years,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Years Worked'),
                items: [0, 1, 2, 3, 4, 5].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                onChanged: (val) => setState(() => _years = val ?? 0),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _checkEligibility,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                padding: EdgeInsets.symmetric(horizontal: 36, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text('Check Eligibility', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 18),
            Text(_result, style: TextStyle(fontSize: 18)),
          ]),
        ),
      ),
    );
  }
}
