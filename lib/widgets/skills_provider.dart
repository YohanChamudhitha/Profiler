import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SkillsProvider with ChangeNotifier {
  List<String> _selectedSkills = [];
  late Box _mydb;

  List<String> get selectedSkills => _selectedSkills;

  SkillsProvider(){
    _init();
  }

  void _init(){
    _mydb = Hive.box('mydb');
    _selectedSkills = List<String>.from(_mydb.get('skills',defaultValue: []));
    notifyListeners();
  }

  void _saveSkills(){
    _mydb.put('skills', _selectedSkills);
  }

  void addSkill(String skill) {
    if (skill.isNotEmpty && !_selectedSkills.contains(skill)) {
      _selectedSkills.add(skill);
      _saveSkills();
      notifyListeners();
    }
  }

  void removeSkill(String skill) {
    _selectedSkills.remove(skill);
    _saveSkills();
    notifyListeners();
  }

  void toggleSkill(String skill) {
    if (_selectedSkills.contains(skill)) {
      _selectedSkills.remove(skill);
    } else {
      _selectedSkills.add(skill);
    }
    _saveSkills();
    notifyListeners();
  }

  void removeAllSkills(){
    _selectedSkills.clear();
    _mydb.delete('skills');
    notifyListeners();
  }
}

