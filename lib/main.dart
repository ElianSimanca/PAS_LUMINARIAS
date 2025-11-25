import 'package:flutter/material.dart';
import 'package:iluminarias/pages/home_page.dart';
import 'package:iluminarias/providers/base_provider.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (_) => BaseProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        title: 'RGB',
        theme: ThemeData.light(),
        home: const HomePage(),
      ),
    ),
  );
}