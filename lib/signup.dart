import 'package:easecash/home.dart';
import 'package:easecash/login.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  Signup({super.key});
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  signup(context) {
    print(emailcontroller.text);
    print(passwordcontroller);

    if (emailcontroller.text.isEmpty || passwordcontroller.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }
    print(emailcontroller.text);
    print(passwordcontroller.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (context) => const Home()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              left: 0,
              child: Container(
                height: 130,
                width: double.infinity,
                color: const Color.fromARGB(255, 15, 53, 83),
              ),
            ),
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),

                child: Padding(
                  padding: EdgeInsets.only(top: 160, left: 16, right: 16),
                  child: Text(
                    'Sign up',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 73, 70, 70),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 100,
              left: 16,
              right: 16,
              child: Container(
                color: Colors.white,
                height: 80,
                width: double.infinity,
                child: Center(
                  child: Text(
                    'CashEase',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                top: 300,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: emailcontroller,
                    obscureText: false,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Email',
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: passwordcontroller,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Password',
                    ),
                  ),
                  SizedBox(height: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 15, 53, 83),
                    ),
                    onPressed: () {
                      signup(context);
                    },
                    child: Text(
                      "Sign up",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(builder: (context) => Login()),
                      );
                    },
                    child: Text(
                      "ALready have an account? ",
                      style: TextStyle(color: const Color.fromARGB(255, 15, 53, 83)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
