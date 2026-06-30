import 'package:flutter/material.dart';
import 'package:quote_app/quoteScreen.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Quotescreen(),
        );
      },
    );
  }
}


/*
Quotes About Life and Perseverance

"You will face many defeats in life, but never let yourself be defeated." — Maya Angelou
"Life is what happens when you're busy making other plans." — John Lennon
"It is during our darkest moments that we must focus to see the light." — Aristotle
"Life is a succession of lessons which must be lived to be understood." — Ralph Waldo

EmersonQuotes About Writing and Creativity

"A word after a word after a word is power." — Margaret Atwood
"You fail only if you stop writing." — Ray Bradbury
"I write for the same reason I breathe — because if I didn't, I would die." — Isaac

 AsimovQuotes About Wisdom and Society
 
 "To thine own self, be true." — William Shakespeare
 "Be kind, for everyone you meet is fighting a hard battle." — Plato
 "What doesn't kill us makes us stronger." — Friedrich Nietzsche 
*/