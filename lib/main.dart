import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Login App',
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                SizedBox(height: 40),

                Container(
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.lock,
                    size: 100,
                    color: Colors.blue,
                  ),
                ),

                SizedBox(height: 30),

                Text(
                  "Welcome Back",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 40),

                // EMAIL FIELD
                TextFormField(
                  controller: emailController,

                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return "Email cannot be empty";
                    }

                    String pattern =
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

                    RegExp regex = RegExp(pattern);

                    if (!regex.hasMatch(value)) {
                      return "Enter valid email";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 20),

                // PASSWORD FIELD
                TextFormField(
                  controller: passwordController,
                  obscureText: isPasswordHidden,

                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Enter your password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),

                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                    ),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return "Password cannot be empty";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),

                // LOGIN BUTTON
                Container(
                  height: 50,

                  child: ElevatedButton(
                    child: Text(
                      "Login",
                      style: TextStyle(fontSize: 18),
                    ),

                    onPressed: () {

                      if (_formKey.currentState!.validate()) {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) => HomeScreen(),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// HOME SCREEN
class HomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
      ),

      body: Center(
        child: Text(
          "Welcome to Home Screen",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}