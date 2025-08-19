import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'education.dart';

class TimelineWidget extends StatelessWidget {
  final Education education;
  final bool isFirst;
  final bool isLast;
  const TimelineWidget({
    super.key,
    required this.education,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final userInfo = Provider.of<UserInfo>(context, listen: false);
    return TimelineTile(
      beforeLineStyle: LineStyle(color: Colors.white24),
      indicatorStyle: IndicatorStyle(
        width: 25,
        height: 25,
        iconStyle: IconStyle(iconData: Icons.school, color: Colors.white),
        color: Colors.deepPurpleAccent,
      ),
      isFirst: isFirst,
      isLast: isLast,
      endChild: Padding(
        padding: const EdgeInsets.only(left: 30, top: 20),
        child: Dismissible(
          key: ValueKey(education.hashCode),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            userInfo.removeEducationByKey(education.key);
          },
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  education.school,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  education.qualification,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${DateFormat('MMM yyyy').format(education.sDate)} - ${DateFormat('MMM yyyy').format(education.eDate)}',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
