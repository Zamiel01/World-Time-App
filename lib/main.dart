import 'package:flutter/material.dart';
import './pages/home.dart';
import './pages/choose.dart';
import './pages/loading.dart';

void main() => runApp(MaterialApp(
  //when you use intialRoute yo specify which route should load first if you dont the route with '/' will load first
  initialRoute: '/',
 routes: {
  '/': (context) => loading(),
  '/home': (context) => Home(),
  '/location': (context) => Choose(),
},

));
