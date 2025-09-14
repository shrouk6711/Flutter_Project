import 'package:flutter/material.dart';
import 'package:yumquick/features/view/search_view.dart';


class YumQuick extends StatelessWidget {
  const YumQuick({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchView(),
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'League Spartan',
      ),
    );
  }
}
