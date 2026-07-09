import 'package:flutter/material.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,

body: Padding(
padding: const EdgeInsets.all(8.0),

child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [

SizedBox(height: 50),

Image.asset(
"assets/images/Illustration.png",
height: 400,
),

SizedBox(height: 30),

Text(
"Welcome to our app",
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: Color( 0xFF7F4E1D),
),
),

SizedBox(height: 15),

Text(
" Shop online and get groceries delivered/n"
    " from stores to your home in as fast as 1 hour ",
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 18,
color: Colors.grey,
),
),

  SizedBox(height: 40),

ElevatedButton(
onPressed: () {},

style: ElevatedButton.styleFrom(
backgroundColor: Color(0xffF74E1D),
padding: EdgeInsets.symmetric(vertical: 15),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(30),
),
),
child: Text(
"Sign up",
style: TextStyle(
fontSize: 18,
color: Colors.white,
),
),
),
SizedBox(height: 20),

OutlinedButton(
onPressed: () {},

style: OutlinedButton.styleFrom(
padding: EdgeInsets.symmetric(vertical: 15),
side: BorderSide(
color: Color(0xffF74E1D),
),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(30),
),
),

child: Text(
"Sign in",
style: TextStyle(
fontSize: 18,
color: Color(0xffF74E1D),
),
),
),
],
),
),
);
}
}