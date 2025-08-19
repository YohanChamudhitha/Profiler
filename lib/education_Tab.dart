import 'package:birth_picker/birth_picker.dart';
import 'package:flutter/material.dart';
import 'package:profiler/widgets/textField_type.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';
import 'widgets/education.dart';

class EducationTab extends StatefulWidget {
  const EducationTab({super.key});

  @override
  State<EducationTab> createState() => _EducationTabState();
}

class _EducationTabState extends State<EducationTab> {
  late TextEditingController schoolController;
  late TextEditingController qualController;
  DateTime? selectedSDate;
  DateTime? selectedEDate;

  @override
  void initState() {
    super.initState();
    schoolController = TextEditingController();
    qualController = TextEditingController();
  }

  @override
  void dispose() {
    schoolController.dispose();
    qualController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      color: Colors.white.withOpacity(0.04),
      child: ListView(
        children: [
          TextfieldType(
            onChanged: (value) {},
            controller: schoolController,
            hintText: 'Your Institute',
            text: 'School \\ Institute',
          ),
          TextfieldType(
            onChanged: (value) {},
            hintText: 'Your Qualification',
            text: 'Qualification',
            controller: qualController,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Start Date', style: TextStyle(fontSize: 20)),
                BirthPicker(
                  decorationBuilder: (bool isFocused) {
                    return BoxDecoration(
                      border: Border.all(
                        color: isFocused ? Colors.black : Colors.white,
                        width: isFocused ? 2.0 : 2.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    );
                  },
                  onChanged: (dateTime) {
                    if (dateTime != null) {
                      setState(() {
                        selectedSDate = dateTime;
                      });
                    }
                    print("No Date Selected");
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('End Date', style: TextStyle(fontSize: 20)),
                BirthPicker(
                  decorationBuilder: (bool isFocused) {
                    return BoxDecoration(
                      border: Border.all(
                        color: isFocused ? Colors.black : Colors.white,
                        width: isFocused ? 2.0 : 2.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    );
                  },
                  onChanged: (dateTime) {
                    if (dateTime != null) {
                      setState(() {
                        selectedEDate = dateTime;
                      });
                    }
                    print("No Date Selected");
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shadowColor: Colors.deepPurpleAccent,
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (schoolController.text.isNotEmpty &&
                            qualController.text.isNotEmpty &&
                            selectedSDate != null &&
                            selectedEDate != null) {
                          final newEducation = Education(
                            school: schoolController.text,
                            qualification: qualController.text,
                            sDate: selectedSDate!,
                            eDate: selectedEDate!,
                          );

                          context.read<UserInfo>().addEducation(newEducation);

                          context.read<UserInfo>().loadEducationList();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Education added')),
                          );

                          schoolController.clear();
                          qualController.clear();
                          setState(() {
                            selectedSDate = null;
                            selectedEDate = null;
                          });
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Please fill all fields')),
                          );
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, size: 25),
                          SizedBox(width: 10),
                          Text('Add Education', style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
