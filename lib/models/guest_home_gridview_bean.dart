import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Brand = GuestHomeGridViewBean
// BrandsList = GuestHomeGridViewBeanList

class GuestHomeGridViewBean {
  String id = UniqueKey().toString();
  String? name;
  String logo;
  bool selected;
  double rate;
  Color color;

  GuestHomeGridViewBean(
      this.name, this.logo, this.color, this.selected, this.rate);
}

class GuestHomeGridViewBeanList {
  List<GuestHomeGridViewBean> _list = [];

  List<GuestHomeGridViewBean> get list => _list;

  GuestHomeGridViewBeanList() {
    _list = [
      new GuestHomeGridViewBean(
          'Hospitals', "assets/slider.png", Colors.greenAccent, true, 4.3),
      new GuestHomeGridViewBean(
          'Near By', "assets/slider.png", Colors.cyan, false, 4.3),
      new GuestHomeGridViewBean(
          'Health Camps', "assets/camps.png", Colors.blueAccent, false, 4.3),
      new GuestHomeGridViewBean(
          'Scheme Coverage', "assets/camps.png", Colors.orange, false, 4.3),
      new GuestHomeGridViewBean(
          'FAQs', "assets/camps.png", Colors.pinkAccent, false, 4.3),
      new GuestHomeGridViewBean('Contact Us', "assets/camps.png",
          Colors.deepPurpleAccent, false, 4.3),
      new GuestHomeGridViewBean(
          'Board Of Trustees', "assets/camps.png", Colors.brown, false, 4.3),
      /* new GuestHomeGridViewBean('Adidas', 'img/logo-10.svg', Colors.blueAccent, false, 4.3),
      new GuestHomeGridViewBean('Crocs', 'img/logo-11.svg', Colors.redAccent, false, 4.3),*/
    ];
  }

  selectById(String id) {
    this._list.forEach((GuestHomeGridViewBean guestHomeGridViewBean) {
      guestHomeGridViewBean.selected = false;
      if (guestHomeGridViewBean.id == id) {
        guestHomeGridViewBean.selected = true;
      }
    });
  }
}
