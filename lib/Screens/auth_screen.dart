import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:spot_wise/Screens/home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isSignUp = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image with blur effect
          Positioned.fill(
            child: Image.asset(
              'Assets/images/background.png', // Update your asset path here
              fit: BoxFit.cover,
            ),
          ),
          Container(
            color: Colors.black
                .withOpacity(0.5), // Adjusted overlay for better contrast
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 80),
                const Icon(Icons.local_parking, size: 50, color: Colors.blue),
                const Text(
                  'Parking App',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color:
                        Colors.white, // Changed to white for better visibility
                  ),
                ),
                const Text(
                  'Welcome',
                  style: TextStyle(
                      fontSize: 24, color: Colors.white), // Changed to white
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    'Access your account or create a new one below.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white54), // Changed to a lighter white
                  ),
                ),
                const SizedBox(height: 20),
                // Toggle between Sign Up and Sign In
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isSignUp = true;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 30),
                        decoration: BoxDecoration(
                          color: isSignUp ? Colors.blue : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.blue),
                        ),
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                              color: isSignUp ? Colors.white : Colors.blue),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isSignUp = false;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 30),
                        decoration: BoxDecoration(
                          color: !isSignUp ? Colors.blue : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.blue),
                        ),
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                              color: !isSignUp ? Colors.white : Colors.blue),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Display respective form based on the tab
                if (isSignUp) const SignUpForm() else SignInForm(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          // Email
          TextField(
            controller: emailController,
            style:
                const TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle:
                  const TextStyle(color: Colors.white), // Label text white
              hintText: 'Enter your email',
              hintStyle: const TextStyle(
                  color: Colors.white70), // Hint text in lighter white
              enabledBorder: OutlineInputBorder(
                borderSide:
                    const BorderSide(color: Colors.white), // White border
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white), // White border when focused
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          // Password
          TextField(
            controller: passwordController,
            obscureText: !isPasswordVisible,
            style:
                const TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle:
                  const TextStyle(color: Colors.white), // Label text white
              hintText: 'Enter your password',
              hintStyle: const TextStyle(
                  color: Colors.white70), // Hint text in lighter white
              enabledBorder: OutlineInputBorder(
                borderSide:
                    const BorderSide(color: Colors.white), // White border
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white), // White border when focused
                borderRadius: BorderRadius.circular(30),
              ),
              suffixIcon: IconButton(
                icon: Icon(isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off),
                color: Colors.white, // Icon color to white
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Confirm Password
          TextField(
            controller: confirmPasswordController,
            obscureText: !isPasswordVisible,
            style:
                const TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Confirm Password',
              labelStyle:
                  const TextStyle(color: Colors.white), // Label text white
              hintText: 'Re-enter your password',
              hintStyle: const TextStyle(
                  color: Colors.white70), // Hint text in lighter white
              enabledBorder: OutlineInputBorder(
                borderSide:
                    const BorderSide(color: Colors.white), // White border
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white), // White border when focused
                borderRadius: BorderRadius.circular(30),
              ),
              suffixIcon: IconButton(
                icon: Icon(isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off),
                color: Colors.white, // Icon color to white
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Create Account Button
          ElevatedButton(
            onPressed: () async {
              if (passwordController.text == confirmPasswordController.text &&
                  passwordController.text.isNotEmpty &&
                  emailController.text.isNotEmpty) {
                final response = await Supabase.instance.client.auth.signUp(
                  email: emailController.text.trim(),
                  password: passwordController.text,
                );
                if (response.user != null) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Account created successfully"),
                  ));
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                        "Error: ${response.user == null ? 'Authentication failed' : 'Unknown error'}"),
                  ));
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Passwords do not match or fields are empty"),
                ));
              }
            },
            style: ElevatedButton.styleFrom(
              padding:
                  const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Create Account'),
          ),
        ],
      ),
    );
  }
}

class SignInForm extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          // Email
          TextField(
            controller: emailController,
            style:
                const TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle:
                  const TextStyle(color: Colors.white), // Label text white
              hintText: 'Enter your email',
              hintStyle: const TextStyle(
                  color: Colors.white70), // Hint text in lighter white
              enabledBorder: OutlineInputBorder(
                borderSide:
                    const BorderSide(color: Colors.white), // White border
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white), // White border when focused
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          // Password
          TextField(
            controller: passwordController,
            obscureText: true,
            style:
                const TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle:
                  const TextStyle(color: Colors.white), // Label text white
              hintText: 'Enter your password',
              hintStyle: const TextStyle(
                  color: Colors.white70), // Hint text in lighter white
              enabledBorder: OutlineInputBorder(
                borderSide:
                    const BorderSide(color: Colors.white), // White border
                borderRadius: BorderRadius.circular(30),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Colors.white), // White border when focused
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Sign In Button
          ElevatedButton(
            onPressed: () async {
              if (emailController.text.isEmpty ||
                  passwordController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Please enter email and password")),
                );
                return;
              }

              final response =
                  await Supabase.instance.client.auth.signInWithPassword(
                email: emailController.text.trim(),
                password: passwordController.text,
              );

              if (response.session != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Sign in successful")),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(
                      "Error: ${response.session == null ? 'Invalid credentials' : 'Unknown error'}"),
                ));
              }
            },
            style: ElevatedButton.styleFrom(
              padding:
                  const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Sign In'),
          ),
          TextButton(
            onPressed: () {
              // Navigate to Forgot Password screen (Not implemented yet)
            },
            child: const Text(
              'Forgot Password?',
              style: TextStyle(color: Colors.white), // Button text color white
            ),
          ),
        ],
      ),
    );
  }
}
