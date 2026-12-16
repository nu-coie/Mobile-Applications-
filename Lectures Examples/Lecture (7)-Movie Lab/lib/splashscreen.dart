import 'package:flutter/material.dart';
import 'Home.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff07141e),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('images/splash20026.png',fit: BoxFit.cover,),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Color(0xe607141e),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      Text('Explore Movies', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white)),
                      SizedBox(height: 12),
                      Text('Discover movies, ratings and stories.', textAlign: TextAlign.center,style: TextStyle(color: Colors.white),),
                      SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff82920b),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.all(16),
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => Home()));
                          },
                          child: Text('Enter Now'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
