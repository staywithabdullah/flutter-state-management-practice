import 'package:flutter/material.dart';

class CounterViewmodel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment(){
    _count+=1;
    print("After increment: $_count");
    notifyListeners();
  }

  void decrement(){
    _count-=1;
    print("After decrement: $_count");
    notifyListeners();
  }
}