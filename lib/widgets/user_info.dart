import 'dart:core';
import 'education.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'experience.dart';

class UserInfo extends ChangeNotifier {
  late Box _mydb;
  late Box<Education> _educationBox;
  late Box<Experience> _experienceBox;

  Future<void> init() async {
    _mydb = Hive.box('mydb');
    _educationBox = Hive.box<Education>('educationBox');
    _experienceBox = Hive.box<Experience>('experienceBox');

    _educationList = _educationBox.values.toList();
    _experienceList = _experienceBox.values.toList();

    notifyListeners();
  }

  String name;
  String callname;
  String email;
  String phone;
  String address;
  String about;
  String city;
  String nationality;
  DateTime? dateOfBirth;

  UserInfo({
    this.name = 'John Doe',
    this.callname = 'John Doe',
    this.phone = '0112345678',
    this.email = 'abc@gmail.com',
    this.address = 'Colombo, Sri Lanka',
    this.about =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec venenatis convallis eros, eu lobortis urna feugiat sed. Sed et ex id mauris varius laoreet non et diam. Nunc non purus sed arcu ultricies tincidunt vitae in mi. Phasellus quis ultrices lacus. Phasellus eros arcu, rutrum quis interdum sed, venenatis ut justo. Ut viverra tristique nulla. Quisque ornare quam eros, id venenatis justo molestie eu. Aenean suscipit risus id nibh eleifend, non finibus leo pellentesque. Ut nec neque dui. Suspendisse pulvinar nisl sit amet nulla consequat, vitae consectetur mauris vestibulum. In purus nibh, pretium pulvinar augue laoreet, semper dapibus est. Ut semper dictum convallis. Fusce sed libero dolor. Nulla interdum pharetra nisl, placerat hendrerit risus molestie in. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
    this.city = 'Colombo',
    this.nationality = '🇱🇰 Sri Lanka',
  });

  List<Education> _educationList = [];
  List<Education> get educationList => _educationList;
  void addEducation(Education newEducation) async {
    await _educationBox.add(newEducation);
    _educationList = _educationBox.values.toList();
    notifyListeners();
    //retrieve data from hive list
    /*   for (var i=0; i< _educationBox.length; i++){
      final edu = _educationBox.getAt(i);
      if(edu !=null){
        print(edu.school);
      }
    }*/
  }

  void removeEducationByKey(dynamic key) async {
    await _educationBox.delete(key);
    _educationList = _educationBox.values.toList();
    notifyListeners();
  }

  Future<void> loadEducationList() async {
    _educationList = _educationBox.values.toList();
    notifyListeners();
  }

  List<Experience> _experienceList = [];
  List<Experience> get experienceList => _experienceList;
  void addExperience(Experience newExperience) async {
    await _experienceBox.add(newExperience);
    _experienceList = _experienceBox.values.toList();
    notifyListeners();

    for (var i = 0; i < _experienceBox.length; i++) {
      final exp = _experienceBox.getAt(i);
      if (exp != null) {
        print(exp.position);
      }
    }
  }

  void removeExperienceByKey(dynamic key) async {
    await _experienceBox.delete(key);
    _experienceList = _experienceBox.values.toList();
    notifyListeners();
  }

  Future<void> loadExperienceList() async {
    _experienceList = _experienceBox.values.toList();
    notifyListeners();
  }
  /*List<Experienc> _experienceList = [];
  List<Experienc> get experienceList => _experienceList;
  void addExperienc (Experienc newExperience){
    _experienceList.add(newExperience);
    notifyListeners();
  }*/

  void username({required String newUserName}) async {
    name = newUserName;
    notifyListeners();
    _mydb.put(1, name);
  }

  List<String> get firstTwoNames {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.take(2).toList();
  }

  void cityname({required String newcityname}) async {
    city = newcityname;
    notifyListeners();
    _mydb.put(2, city);
    print(_mydb.get(2));
  }

  void countryname({required String newcountryname}) async {
    nationality = newcountryname;
    notifyListeners();
    _mydb.put(3, nationality);
    print(_mydb.get(3));
  }

  void aboutinfo({required String newabout}) async {
    about = newabout;
    notifyListeners();
    _mydb.put(4, about);
  }

  void mailnfo({required String newmail}) async {
    email = newmail;
    notifyListeners();
  }

  void phoneinfo({required String newphone}) async {
    phone = newphone;
    notifyListeners();
  }

  void addressinfo({required String newaddress}) async {
    address = newaddress;
    notifyListeners();
  }
}
