import 'package:flutter/material.dart';
import 'package:profiler/widgets/skills_provider.dart';
import 'package:provider/provider.dart';

class SkillsTab extends StatelessWidget {
  final List<String> predefinedSkills = [
    'Flutter',
    'Dart',
    'UI Design',
    'Firebase',
    'SQL',
  ];
  final TextEditingController skillController = TextEditingController();

  SkillsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SkillsProvider>(context);
    final selectedSkills = provider.selectedSkills;

    return Scaffold(
      appBar: AppBar(title: Text("Skills")),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 16,
          left: 16,
          right: 16,
          bottom: 70,
        ),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: predefinedSkills.map((skill) {
                final isSelected = selectedSkills.contains(skill);
                return ChoiceChip(
                  label: Text(skill),
                  selected: isSelected,
                  onSelected: (_) => provider.toggleSkill(skill),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            TextField(
              controller: skillController,
              decoration: InputDecoration(
                labelText: 'Add custom skill',
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    final skill = skillController.text.trim();
                    if (skill.isNotEmpty) {
                      provider.addSkill(skill);
                      skillController.clear();
                    }
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 6,
              children: selectedSkills.map((skill) {
                return Chip(
                  label: Text(skill),
                  onDeleted: () => provider.removeSkill(skill),
                );
              }).toList(),
            ),
            Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: SizedBox(
                width: 150,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.redAccent,
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    context.read<SkillsProvider>().removeAllSkills();
                  },
                  child: Text('Remove All', style: TextStyle(fontSize: 15)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
