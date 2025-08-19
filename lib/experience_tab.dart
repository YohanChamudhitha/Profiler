import 'package:birth_picker/birth_picker.dart';
import 'package:flutter/material.dart';
import 'package:profiler/widgets/textField_type.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';
import 'widgets/experience.dart';

class ExperienceTab extends StatefulWidget {
  const ExperienceTab({super.key});

  @override
  State<ExperienceTab> createState() => _ExperienceTabState();
}

class _ExperienceTabState extends State<ExperienceTab> {
  late TextEditingController companyController;
  late TextEditingController positionController;
  late TextEditingController jobdescController;
  DateTime? sdate;
  DateTime? edate;

  @override
  void initState() {
    super.initState();
    companyController = TextEditingController();
    positionController = TextEditingController();
    jobdescController = TextEditingController();
  }

  @override
  void dispose() {
    companyController.dispose();
    positionController.dispose();
    jobdescController.dispose();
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
            controller: companyController,
            hintText: 'Company Name',
            text: 'Company Name',
          ),
          TextfieldType(
            onChanged: (value) {},
            hintText: 'Position',
            text: 'Position',
            controller: positionController,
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
                        sdate = dateTime;
                      });
                    }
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
                        edate = dateTime;
                      });
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    'Job Description',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                TextField(
                  controller: jobdescController,
                  maxLines: null,
                  minLines: 1,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    hintText: 'Job Description',
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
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
                        if (companyController.text.isNotEmpty &&
                            positionController.text.isNotEmpty &&
                            jobdescController.text.isNotEmpty &&
                            sdate != null &&
                            edate != null) {
                          final newExperience = Experience(
                            company: companyController.text,
                            position: positionController.text,
                            jobDesc: jobdescController.text,
                            sDate: sdate!,
                            eDate: edate!,
                          );

                          context.read<UserInfo>().addExperience(newExperience);

                          context.read<UserInfo>().loadExperienceList();

                          // Optional: feedback
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Experience added')),
                          );

                          // Clear inputs
                          companyController.clear();
                          positionController.clear();
                          jobdescController.clear();
                          setState(() {
                            sdate = null;
                            edate = null;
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
                          Text(
                            'Add Experience',
                            style: TextStyle(fontSize: 20),
                          ),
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
