import 'package:flutter/material.dart';
import 'package:profiler/education_Tab.dart';
import 'package:profiler/experience_tab.dart';
import 'package:profiler/personalTab.dart';
import 'package:profiler/skills_Tab.dart';

class Edit extends StatelessWidget {
  //final UserInfo userInfo;

  const Edit({super.key /*required this.userInfo*/}); // ✅ properly use it

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            isScrollable: true,
            tabs: const [
              Tab(text: 'Personal'),
              Tab(text: 'Education'),
              Tab(text: 'Experience'),
              Tab(text: 'Skills'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            PersonalTab(), // ✅ shared instance
            EducationTab(),
            ExperienceTab(),
            SkillsTab(),
          ],
        ),
      ),
    );
  }
}
