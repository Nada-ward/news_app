import 'package:flutter/material.dart';

class SearchProvider extends ChangeNotifier{

  String? onChangedText;

  void setOnChangedText(String value){
    onChangedText=value;
    if (onChangedText != value) {
      onChangedText = value;
      notifyListeners();
    }
  }

}