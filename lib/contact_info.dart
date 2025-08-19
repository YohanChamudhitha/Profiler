import 'package:flutter/material.dart';
import 'package:profiler/widgets/contact_widget.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';

class ContactInfo extends StatelessWidget {
  final UserInfo userInfo;

  const ContactInfo({super.key, required this.userInfo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      child: Dialog(
        alignment: Alignment.bottomCenter,
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.fromLTRB(30, 10, 30, 10),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.only(topRight: Radius.circular(100)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Contact Info",
                style: TextStyle(
                  color: Colors.purpleAccent,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Email
              ContactWidget(
                text: context.watch<UserInfo>().email,
                textAlign: TextAlign.left,
                icon: Icons.mail_outline,
              ),

              // Phone
              ContactWidget(
                text: context.watch<UserInfo>().phone,
                textAlign: TextAlign.left,
                icon: Icons.phone,
              ),

              // About or Address
              ContactWidget(
                text: context.watch<UserInfo>().address,
                textAlign: TextAlign.left,
                icon: Icons.location_on,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.facebook, size: 30, color: Colors.blue),
                  Icon(Icons.messenger),
                  Icon(Icons.messenger),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
