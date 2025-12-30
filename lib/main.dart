import 'package:flutter/material.dart';
// import 'screens/signup_screen.dart';

void main() {
  runApp(const EmployeeApp());
}

class EmployeeApp extends StatelessWidget {
  const EmployeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Employee Profile App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const SignupScreen(),
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(title: const Text("Employee Signup")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
              ),
            ),
            const SizedBox(height: 20),

            customField("Employee ID"),
            customField("Employee Name"),
            customField("Department / Position"),
            customField("Joining Date"),
            customField("Contact Number"),
            customField("Email"),
            customField("Password", isPassword: true),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customField(String label, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(title: const Text("Employee Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customField("Email"),
            customField("Password", isPassword: true),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                child: const Text("Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customField(String label, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(title: const Text("Employee Profile")),
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                    "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
                  ),
                ),
                SizedBox(height: 15),
                Text("Employee ID: EMP001",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Name: Rahul Sharma"),
                Text("Department: Software Developer"),
                Text("Joining Date: 01 Jan 2024"),
                Text("Contact: 9876543210"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}





//TODO: grok
/*import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
// import 'package:intl/intl.dart';


void main() {
  runApp(MyApp());
  // runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Profiles',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
      home: LoginScreen(),
      routes: {
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() async {
    /*// final prefs = await SharedPre
    // final prefs = await SharedPreferences.getInstance();
    final id = _idController.text;
    final password = _passwordController.text;
    final employeeJson = prefs.getString(id);
    if (employeeJson != null) {
      final employee = Employee.fromJson(jsonDecode(employeeJson));
      if (employee.password == password) {
        Navigator.pushNamed(context, '/home', arguments: employee);
      } else {
        _showError('Wrong password');
      }
    } else {
      _showError('ID not found');
    }*/
    // Navigator.pushNamed(context, '/home', arguments: employee);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[300]!, Colors.blue[100]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Login', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 20),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _idController,
                        decoration: InputDecoration(labelText: 'Employee ID', icon: Icon(Icons.badge)),
                      ),
                      TextField(
                        controller: _passwordController,
                        decoration: InputDecoration(labelText: 'Password', icon: Icon(Icons.lock)),
                        obscureText: true,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: (){
                          // _login();
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
                        },
                        child: Text('Login'),
                      ),
                    ],
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/signup'),
                child: Text('Don\'t have an account? Sign Up', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _departmentController = TextEditingController();
  final _positionController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();
  DateTime? _joiningDate;
  File? _photo;
  // final picker = ImagePicker();

  /*Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _photo = File(pickedFile.path);
      });
    }
  }*/

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _joiningDate = picked;
      });
    }
  }

  /*void _signup() async {
    final id = _idController.text;
    if (id.isEmpty) {
      _showError('Enter ID');
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(id)) {
      _showError('ID already exists');
      return;
    }
    String? photoPath;
    if (_photo != null) {
      final directory = await getApplicationDocumentsDirectory();
      final path = '${directory.path}/$id.jpg';
      await _photo!.copy(path);
      photoPath = path;
    }
    final employee = Employee(
      id: id,
      name: _nameController.text,
      photoPath: photoPath,
      department: _departmentController.text,
      position: _positionController.text,
      joiningDate: _joiningDate ?? DateTime.now(),
      contact: _contactController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
    prefs.setString(id, jsonEncode(employee.toJson()));
    Navigator.pushNamed(context, '/home', arguments: employee);
  }*/

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green[300]!, Colors.green[100]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text('Sign Up', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 20),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(controller: _idController, decoration: InputDecoration(labelText: 'Employee ID', icon: Icon(Icons.badge))),
                      TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Name', icon: Icon(Icons.person))),
                      TextField(controller: _passwordController, decoration: InputDecoration(labelText: 'Password', icon: Icon(Icons.lock)), obscureText: true),
                      ElevatedButton.icon(onPressed: (){}, icon: Icon(Icons.image), label: Text('Pick Photo')),
                      if (_photo != null) ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.file(_photo!, height: 100)),
                      TextField(controller: _departmentController, decoration: InputDecoration(labelText: 'Department', icon: Icon(Icons.business))),
                      TextField(controller: _positionController, decoration: InputDecoration(labelText: 'Position', icon: Icon(Icons.work))),
                      ElevatedButton.icon(
                        onPressed: _selectDate,
                        icon: Icon(Icons.calendar_today),
                        label: Text(_joiningDate == null ? 'Select Joining Date' :'' ),
                        // label: Text(_joiningDate == null ? 'Select Joining Date' : DateFormat('yyyy-MM-dd').format(_joiningDate!)),
                      ),
                      TextField(controller: _contactController, decoration: InputDecoration(labelText: 'Contact (Phone)', icon: Icon(Icons.phone)), keyboardType: TextInputType.phone),
                      TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email', icon: Icon(Icons.email)), keyboardType: TextInputType.emailAddress),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: (){
                          // _signup();
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                        }, child: Text('Sign Up')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final employee = ModalRoute.of(context)!.settings.arguments as Employee;
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[100]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // if (employee.photoPath != null)
                    Center(
                      child: ClipOval(
                        child: Image.asset('', height: 150, width: 150, fit: BoxFit.cover),
                        // child: Image.file(File(employee.photoPath!), height: 150, width: 150, fit: BoxFit.cover),
                      ),
                    ),
                  SizedBox(height: 20),
                  ListTile(leading: Icon(Icons.badge), title: Text('Employee ID: ')),
                  // ListTile(leading: Icon(Icons.badge), title: Text('Employee ID: ${employee.id}')),
                  ListTile(leading: Icon(Icons.person), title: Text('Name: ')),
                  // ListTile(leading: Icon(Icons.person), title: Text('Name: ${employee.name}')),
                  ListTile(leading: Icon(Icons.business), title: Text('Department: ')),
                  // ListTile(leading: Icon(Icons.business), title: Text('Department: ${employee.department}')),
                  ListTile(leading: Icon(Icons.work), title: Text('Position: ')),
                  // ListTile(leading: Icon(Icons.work), title: Text('Position: ${employee.position}')),
                  ListTile(leading: Icon(Icons.calendar_today), title: Text('Joining Date: ')),
                  // ListTile(leading: Icon(Icons.calendar_today), title: Text('Joining Date: /*${DateFormat('yyyy-MM-dd').format(employee.joiningDate)}*/')),
                  ListTile(leading: Icon(Icons.phone), title: Text('Contact: ')),
                  // ListTile(leading: Icon(Icons.phone), title: Text('Contact: ${employee.contact}')),
                  ListTile(leading: Icon(Icons.email), title: Text('Email: ')),
                  // ListTile(leading: Icon(Icons.email), title: Text('Email: ${employee.email}')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class Employee {
  final String id;
  final String name;
  final String? photoPath;
  final String department;
  final String position;
  final DateTime joiningDate;
  final String contact;
  final String email;
  final String password;

  Employee({
    required this.id,
    required this.name,
    this.photoPath,
    required this.department,
    required this.position,
    required this.joiningDate,
    required this.contact,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'photoPath': photoPath,
    'department': department,
    'position': position,
    'joiningDate': joiningDate.toIso8601String(),
    'contact': contact,
    'email': email,
    'password': password,
  };

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    id: json['id'],
    name: json['name'],
    photoPath: json['photoPath'],
    department: json['department'],
    position: json['position'],
    joiningDate: DateTime.parse(json['joiningDate']),
    contact: json['contact'],
    email: json['email'],
    password: json['password'],
  );
}*/




//TODO: Black box ai
/*// Flutter app for Employee Profiles with attractive design
// यह ऐप Employee Profiles के लिए है जिसमें आकर्षक डिज़ाइन है।
// इसमें 3 स्क्रीन हैं: 1. Sign Up, 2. Login, 3. Home
// Employee fields: Employee ID, Name, Photo, Department/Position, Joining Date, Contact details

import 'package:flutter/material.dart';

void main() {
  runApp(EmployeeProfilesApp());
}

class EmployeeProfilesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Profiles',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/login', // शुरू में login screen
      routes: {
        '/signup': (context) => SignUpScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}

// Sign Up Screen - आकर्षक डिज़ाइन के साथ
class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade300, Colors.purple.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter email';
                          }
                          return null;
                        },
                        onSaved: (value) => _email = value!,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter password';
                          }
                          return null;
                        },
                        onSaved: (value) => _password = value!,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            // Sign up logic here (e.g., API call)
                            Navigator.pushReplacementNamed(context, '/login');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        ),
                        child: Text('Sign Up'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        child: Text('Already have an account? Login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Login Screen - आकर्षक डिज़ाइन के साथ
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade300, Colors.blue.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter email';
                          }
                          return null;
                        },
                        onSaved: (value) => _email = value!,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter password';
                          }
                          return null;
                        },
                        onSaved: (value) => _password = value!,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            // Login logic here (e.g., API call)
                            Navigator.pushReplacementNamed(context, '/home');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        ),
                        child: Text('Login'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/signup');
                        },
                        child: Text('Don\'t have an account? Sign Up'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Home Screen - Employee profiles display with attractive design
class HomeScreen extends StatelessWidget {
  // Sample employee data - आप इसे database से load कर सकते हैं
  final List<Map<String, String>> employees = [
    {
      'id': 'EMP001',
      'name': 'Rahul Sharma',
      'photo': 'https://via.placeholder.com/150', // Placeholder image
      'department': 'IT',
      'position': 'Developer',
      'joiningDate': '2020-01-15',
      'contact': '+91 9876543210',
    },
    {
      'id': 'EMP002',
      'name': 'Priya Singh',
      'photo': 'https://via.placeholder.com/150',
      'department': 'HR',
      'position': 'Manager',
      'joiningDate': '2019-05-20',
      'contact': '+91 9876543211',
    },
    // Add more employees as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Employee Profiles'),
        backgroundColor: Colors.purple,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade100, Colors.blue.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          itemCount: employees.length,
          itemBuilder: (context, index) {
            final employee = employees[index];
            return Card(
              margin: EdgeInsets.all(10),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(employee['photo']!),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ID: ${employee['id']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text('Name: ${employee['name']}'),
                          Text('Department: ${employee['department']}'),
                          Text('Position: ${employee['position']}'),
                          Text('Joining Date: ${employee['joiningDate']}'),
                          Text('Contact: ${employee['contact']}'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}*/


//TODO: Gemini ui
/*
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(EmployeeApp());
}

class EmployeeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primarySwatch: Colors.indigo,
      ),
      home: LoginScreen(),
    );
  }
}

// --- 1. LOGIN SCREEN ---
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back!", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.indigo)),
            Text("Login to continue", style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(height: 40),
            TextField(decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder())),
            SizedBox(height: 20),
            TextField(obscureText: true, decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder())),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen())),
                child: Text("LOGIN", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen())),
                child: Text("Don't have an account? Sign Up"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- 2. SIGN UP SCREEN ---
class SignUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Create Account", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.indigo)),
            SizedBox(height: 20),
            Center(
              child: CircleAvatar(radius: 50, backgroundColor: Colors.indigo.withOpacity(0.1), child: Icon(Icons.add_a_photo, size: 40, color: Colors.indigo)),
            ),
            SizedBox(height: 20),
            _buildTextField("Full Name"),
            _buildTextField("Employee ID"),
            _buildTextField("Department / Position"),
            _buildTextField("Contact Details"),
            _buildTextField("Joining Date (DD/MM/YYYY)"),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                onPressed: () => Navigator.pop(context),
                child: Text("REGISTER", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(decoration: InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
    );
  }
}

// --- 3. HOME SCREEN (Employee Profile List) ---
class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> employees = [
    {"name": "Rahul Sharma", "id": "EMP101", "pos": "Mobile Developer", "date": "12-Jan-2022"},
    {"name": "Priya Singh", "id": "EMP102", "pos": "UI/UX Designer", "date": "05-Mar-2023"},
    {"name": "Amit Kumar", "id": "EMP103", "pos": "Project Manager", "date": "20-Aug-2021"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F9),
      appBar: AppBar(
        title: Text("Employee Directory", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(15),
        itemCount: employees.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.indigo,
                    child: Text(employees[index]['name']![0], style: TextStyle(color: Colors.white, fontSize: 24)),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(employees[index]['name']!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(employees[index]['pos']!, style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.w500)),
                        Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("ID: ${employees[index]['id']}", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text("Joined: ${employees[index]['date']}", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}*/
