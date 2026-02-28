// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:chat/pages/mainpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_database/firebase_database.dart';

Future<UserCredential> signInWithGoogle() async {
  final googleUser = await GoogleSignIn().signIn();
  if (googleUser == null) {
    throw Exception('Sign-in aborted by user');
  }

  final googleAuth = await googleUser.authentication;

  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth.accessToken,
    idToken: googleAuth.idToken,
  );

  final userCred = await FirebaseAuth.instance.signInWithCredential(credential);

  final user = userCred.user;
  if (user == null) {
    throw Exception('Firebase user is null after sign-in');
  }

  // Write/update in Realtime Database
  final db = FirebaseDatabase.instance;
  await db.ref('users/${user.uid}').update({
    'displayName': user.displayName ?? '',
    'email': user.email ?? '',
    'photoURL': user.photoURL ?? '',
    'lastLoginAt': ServerValue.timestamp,
  });

  return userCred;
}

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 200,
            left: 100,
            child: Lottie.asset(
              'assets/icons/logo.json',
              width: 230,
              height: 230,
              fit: BoxFit.fill,
              repeat: true, // Set to false if you want it to play once
              reverse: false,
              animate: true,
            ),
          ),
          Positioned(
            top: 450,
            left: 120,
            child: Text(
              "Place Login",
              style: TextStyle(
                fontSize: 30,
                fontFamily: "round",
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Positioned(
            top: 550,
            left: 60,
            child: GestureDetector(
              onTap: () async {
                await signInWithGoogle();
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Mainpage()),
                  );
                }
              },
              child: Container(
                margin: const EdgeInsets.all(8),
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 121, 119, 119),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Login with Google",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "round",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Image.asset(
                      "assets/icons/google.png",
                      height: 30,
                      width: 30,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
