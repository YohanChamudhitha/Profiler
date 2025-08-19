import 'dart:io';
import 'dart:ui';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:profiler/widgets/profileimageprovider.dart';
import 'package:profiler/widgets/skills_provider.dart';
import 'package:profiler/widgets/timeline_widget.dart';
import 'package:profiler/widgets/timeline_widget_exp.dart';
import 'package:provider/provider.dart';
import 'contact_info.dart';
import 'edit.dart';
import 'widgets/user_info.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _mydb = Hive.box('mydb');

  @override
  Widget build(BuildContext context) {
    final fullName = _mydb.get(1, defaultValue: 'John Doe') as String? ?? '';
    List<String> firstTwoWords = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .toList();
    String displayName = firstTwoWords.join(' ');

    final educationList = context.watch<UserInfo>().educationList;

    Column(
      children: List.generate(educationList.length, (index) {
        final edu = educationList[index];
        final isFirst = index == 0;
        final isLast = index == educationList.length - 1;

        return TimelineWidget(education: edu, isFirst: isFirst, isLast: isLast);
      }),
    );

    final experienceList = context.watch<UserInfo>().experienceList;
    final firstJob = experienceList.isNotEmpty
        ? experienceList.first.position
        : 'No Jobs Added';

    Column(
      children: List.generate(experienceList.length, (index) {
        final exp = experienceList[index];
        final isFirst = index == 0;
        final isLast = index == experienceList.length - 1;

        return TimelineWidgetExp(
          experience: exp,
          isFirst: isFirst,
          isLast: isLast,
        );
      }),
    );

    void contact_info() {
      showModalBottomSheet(
        backgroundColor: Colors.transparent,
        isDismissible: true,
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return ContactInfo(userInfo: UserInfo());
        },
      );
    }

    void edit() {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Edit()));
    }

    final selectedSkills = context.watch<SkillsProvider>().selectedSkills;

    File? profileImage = Provider.of<ProfileImageProvider>(context).imageFile;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            "Curriculum Vitae",
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              contact_info();
            },
            icon: Icon(Icons.message_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              edit();
            },
            icon: Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
      body: Material(
        color: Colors.white.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaY: 10, sigmaX: 10),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.25,
                        height: MediaQuery.of(context).size.width * 0.25,
                        decoration: BoxDecoration(
                          border: Border.all(width: 5, color: Colors.white10),
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white70,
                        ),
                        child: profileImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.file(
                                  profileImage,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Center(child: Icon(Icons.person, size: 50)),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AutoSizeText(
                          displayName.isEmpty ? 'No Name' : displayName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                          ),
                          maxLines: 1,
                          minFontSize: 12,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(firstJob),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.location_on, color: Colors.green),
                            Text(
                              _mydb.get(2, defaultValue: 'Matugama'),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              context.watch<UserInfo>().nationality,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Flexible(
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 20),
                      child: Text(
                        _mydb.get(
                          4,
                          defaultValue:
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec venenatis convallis eros, eu lobortis urna feugiat sed. Sed et ex id mauris varius laoreet non et diam. Nunc non purus sed arcu ultricies tincidunt vitae in mi. Phasellus quis ultrices lacus. Phasellus eros arcu, rutrum quis interdum sed, venenatis ut justo. Ut viverra tristique nulla. Quisque ornare quam eros, id venenatis justo molestie eu. Aenean suscipit risus id nibh eleifend, non finibus leo pellentesque. Ut nec neque dui. Suspendisse pulvinar nisl sit amet nulla consequat, vitae consectetur mauris vestibulum. In purus nibh, pretium pulvinar augue laoreet, semper dapibus est. Ut semper dictum convallis. Fusce sed libero dolor. Nulla interdum pharetra nisl, placerat hendrerit risus molestie in. Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Text(
                        "Skills",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: selectedSkills.map((skill) {
                        return Chip(
                          label: Text(skill),
                          backgroundColor: Colors.purpleAccent,
                          labelStyle: TextStyle(color: Colors.white),
                        );
                      }).toList(),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        "Education",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 50),
                      child: Column(
                        children: List.generate(educationList.length, (index) {
                          final edu = educationList[index];
                          final isFirst = index == 0;
                          final isLast = index == educationList.length - 1;

                          return TimelineWidget(
                            education: edu,
                            isFirst: isFirst,
                            isLast: isLast,
                          );
                        }),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text(
                        "Experience",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 50),
                      child: Column(
                        children: List.generate(experienceList.length, (index) {
                          final exp = experienceList[index];
                          final isFirst = index == 0;
                          final isLast = index == educationList.length - 1;

                          return TimelineWidgetExp(
                            isFirst: isFirst,
                            isLast: isLast,
                            experience: exp,
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
