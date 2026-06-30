import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class Quotescreen extends StatefulWidget {
  const Quotescreen({super.key});

  @override
  State<Quotescreen> createState() => _QuotescreenState();
}

class _QuotescreenState extends State<Quotescreen> {
  int currentIndex = 0;

  void randomQuotes() {
    final random = Random();
    setState(() {
      currentIndex = random.nextInt(quotes.length);
    });
  }

  @override
  void initState() {
    super.initState();
    randomQuotes();
  }

  final List<Map<String, String>> quotes = [
    {
      "quote":
          "\"You will face many defeats in life, but never let yourself be defeated.\"",
      "author": "— Maya Angelou",
    },
    {
      "quote": "\"Life is what happens when you're busy making other plans.\"",
      "author": "— John Lennon",
    },
    {
      "quote":
          "\"It is during our darkest moments that we must focus to see the light.\"",
      "author": "— Aristotle",
    },
    {
      "quote":
          "\"Life is a succession of lessons which must be lived to be understood.\"",
      "author": "— Ralph Waldo",
    },
    {
      "quote": "\"A word after a word after a word is power.\"",
      "author": "— Margaret Atwood",
    },
    {
      "quote": "\"You fail only if you stop writing.\"",
      "author": "— Ray Bradbur",
    },
    {
      "quote":
          "\"I write for the same reason I breathe — because if I didn't, I would die.\"",
      "author": "— Isaac",
    },
    {
      "quote": "\"To thine own self, be true.\"",
      "author": "— William Shakespeare",
    },
    {
      "quote": "\"Be kind, for everyone you meet is fighting a hard battle.\"",
      "author": "— Plato",
    },
    {
      "quote": "\"What doesn't kill us makes us stronger.\"",
      "author": "— Friedrich Nietzsche ",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quote App'), centerTitle: true),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [ Color(0xFF1D5CF2), Color(0xFFE100FF) ],
           
            // Color(0xFF141E30), Color(0xFF243B55)
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.center,
                height: 30.h,
                width: 80.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        quotes[currentIndex]['quote']!,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Align(
                        alignment: AlignmentGeometry.centerRight,
                        child: Text(
                          quotes[currentIndex]['author']!,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              ElevatedButton(
                onPressed: () {
                  randomQuotes();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'new quote',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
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
