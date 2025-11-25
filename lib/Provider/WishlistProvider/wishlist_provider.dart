import 'package:flutter/material.dart';
import 'package:travel_wish/Model/model.dart';

class WishlistProvider with ChangeNotifier{
  final List<DataModel> _wishList = [];
  List<DataModel> get wishList => _wishList;

  bool inWishList(DataModel data){
    return _wishList.any((element) => element.imagePath == data.imagePath && element.country == data.country && element.place == data.place);
  }

  void toggleWishList(DataModel data){
    if(!inWishList(data)){
      _wishList.add(data);
    }else{
      _wishList.removeWhere((element) => element.imagePath == data.imagePath && element.country == data.country && element.place == data.place);
    }
    notifyListeners();
  }
}