import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'experience.dart';

class TimelineWidgetExp extends StatelessWidget {
  final Experience experience;
  final bool isFirst;
  final bool isLast;
  const TimelineWidgetExp({
    super.key,
    required this.experience,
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
        iconStyle: IconStyle(
          iconData: Icons.business_center,
          color: Colors.white,
        ),
        color: Colors.deepPurpleAccent,
      ),
      isFirst: isFirst,
      isLast: isLast,
      endChild: Padding(
        padding: const EdgeInsets.only(left: 30, top: 20),
        child: Dismissible(
          key: ValueKey(experience.hashCode),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            userInfo.removeExperienceByKey(experience.key);
          },
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  experience.company,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  experience.position,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${DateFormat('MMM yyyy').format(experience.sDate)} - ${DateFormat('MMM yyyy').format(experience.eDate)}',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
