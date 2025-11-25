import 'package:flutter/material.dart';
import 'package:travel_wish/Model/model.dart';

class TravelProvider with ChangeNotifier{
  DataModel? _trablePlace;
  DataModel? get trablePlace => _trablePlace;

  void addDetails(DataModel data){
    _trablePlace = data;
    notifyListeners();
  }
}