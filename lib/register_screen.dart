import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'habit_tracker_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final _nameController =
      TextEditingController();

  final _usernameController =
      TextEditingController();

  double _age = 25;

  String _country = 'United States';

  List<String> _countries = [];

  List<String> selectedHabits = [];

  List<String> availableHabits = [
    'Wake Up Early',
    'Workout',
    'Drink Water',
    'Meditate',
    'Read a Book',
    'Practice Gratitude',
    'Sleep 8 Hours',
    'Eat Healthy',
    'Journal',
    'Walk 10,000 Steps',
  ];

  @override
  void initState() {
    super.initState();
    _fetchCountries();
  }

  Future<void> _fetchCountries() async {
    List<String> countries = [
      'United States',
      'Canada',
      'United Kingdom',
      'Australia',
      'India',
      'Germany',
      'France',
      'Japan',
      'China',
      'Brazil',
      'South Africa'
    ];

    setState(() {
      _countries = countries;
      _countries.sort();
      _country = _countries.first;
    });
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 16,
    );
  }

  void _register() {
    final name = _nameController.text.trim();
    final username =
        _usernameController.text.trim();

    if (name.isEmpty || username.isEmpty) {
      _showToast('Please fill in all fields');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            HabitTrackerScreen(
          username: username,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        title: const Text(
          'Register',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration:
                  const InputDecoration(
                labelText: 'Name',
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller:
                  _usernameController,
              decoration:
                  const InputDecoration(
                labelText: 'Username',
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Age: ${_age.round()}',
            ),

            Slider(
              value: _age,
              min: 21,
              max: 100,
              divisions: 79,
              onChanged: (value) {
                setState(() {
                  _age = value;
                });
              },
            ),

            DropdownButton<String>(
              value: _country,
              isExpanded: true,
              items:
                  _countries.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(country),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _country = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            const Align(
              alignment:
                  Alignment.centerLeft,
              child:
                  Text('Select Your Habits'),
            ),

            Wrap(
              spacing: 8,
              children: availableHabits
                  .map(
                    (habit) => FilterChip(
                      label: Text(habit),
                      selected:
                          selectedHabits
                              .contains(
                                  habit),
                      onSelected:
                          (selected) {
                        setState(() {
                          if (selected) {
                            selectedHabits
                                .add(
                                    habit);
                          } else {
                            selectedHabits
                                .remove(
                                    habit);
                          }
                        });
                      },
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _register,
              child:
                  const Text('Register'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const LoginScreen(),
                  ),
                );
              },
              child: const Text(
                'Already have an account? Login',
              ),
            ),
          ],
        ),
      ),
    );
  }
}