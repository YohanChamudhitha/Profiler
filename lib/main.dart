import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:profiler/widgets/experience.dart';
import 'package:profiler/widgets/profileimageprovider.dart';
import 'package:profiler/widgets/skills_provider.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';
import 'widgets/education.dart';

import 'home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(EducationAdapter());
  Hive.registerAdapter(ExperienceAdapter());

  await Hive.openBox('mydb');
  await Hive.openBox<Education>('educationBox');
  await Hive.openBox<Experience>('experienceBox');

  final userInfo = UserInfo();
  await userInfo.init();
  runApp(MyApp(userInfo: userInfo));
}

class MyApp extends StatelessWidget {
  final UserInfo userInfo;
  const MyApp({super.key, required this.userInfo});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SkillsProvider()),
        ChangeNotifierProvider.value(value: userInfo),
        ChangeNotifierProvider(create: (context) => ProfileImageProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData.dark(),
        home: Home(),
      ),
    );
  }
}
