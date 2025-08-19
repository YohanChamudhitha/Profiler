import 'package:birth_picker/birth_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:profiler/widgets/profile_img_widget.dart';
import 'package:profiler/widgets/textField_type.dart';
import 'package:profiler/widgets/user_info.dart';
import 'package:provider/provider.dart';

class PersonalTab extends StatefulWidget {
  //final UserInfo userInfo;

  const PersonalTab({super.key /*required this.userInfo*/});

  @override
  State<PersonalTab> createState() => _PersonalTabState();
}

class _PersonalTabState extends State<PersonalTab> {
  final TextEditingController _countryController = TextEditingController();
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController aboutController;
  late TextEditingController cityController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
    aboutController = TextEditingController();
    cityController = TextEditingController();
    // _countryController.text = widget.userInfo.nationality ?? '';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    aboutController.dispose();
    cityController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _selectCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      onSelect: (Country country) {
        final selected = '${country.flagEmoji} ${country.name}';
        _countryController.text = selected;
        context.read<UserInfo>().countryname(
          newcountryname: _countryController.text,
        );
        //_countryController.text = selected;
        // widget.userInfo.nationality = selected;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      color: Colors.white.withOpacity(0.04),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ProfileImgWidget(),

            /// Full Name
            TextfieldType(
              controller: nameController,
              hintText: 'Your Full Name',
              text: 'Full Name',
              onChanged: (value) {
                context.read<UserInfo>().username(
                  newUserName: nameController.text,
                );
              },
            ),

            /// Email
            TextfieldType(
              hintText: 'E-Mail',
              controller: emailController,
              text: 'Email',
              onChanged: (value) {
                context.read<UserInfo>().mailnfo(newmail: emailController.text);
              },
            ),

            /// Phone
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 8, right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Phone', style: TextStyle(fontSize: 20)),
                  IntlPhoneField(
                    controller: phoneController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                    initialCountryCode: 'LK',
                    onChanged: (phone) {
                      context.read<UserInfo>().phoneinfo(
                        newphone: phone.completeNumber,
                      );
                    },
                  ),
                ],
              ),
            ),
            TextfieldType(
              hintText: 'City',
              controller: cityController,
              text: 'City',
              onChanged: (value) {
                context.read<UserInfo>().cityname(
                  newcityname: cityController.text,
                );
              },
            ),

            /// Address
            TextfieldType(
              hintText: 'Address',
              controller: addressController,
              text: 'Address',
              onChanged: (value) {
                context.read<UserInfo>().addressinfo(
                  newaddress: addressController.text,
                );
              },
            ),

            /// Date of Birth
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Date of Birth', style: TextStyle(fontSize: 20)),
                  BirthPicker(
                    decorationBuilder: (bool isFocused) {
                      return BoxDecoration(
                        border: Border.all(
                          color: isFocused ? Colors.black : Colors.white,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      );
                    },
                    onChanged: (dateTime) {
                      if (dateTime != null) {}
                    },
                  ),
                ],
              ),
            ),

            /// Nationality
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nationality', style: TextStyle(fontSize: 20)),
                  TextField(
                    controller: _countryController,
                    readOnly: true,
                    onTap: _selectCountry,
                    decoration: InputDecoration(
                      labelText: 'Country',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black, width: 2),
                      ),
                      suffixIcon: Icon(Icons.arrow_drop_down),
                    ),
                  ),
                ],
              ),
            ),

            /// About
            TextfieldType(
              controller: aboutController,
              hintText: 'Tell Us About Yourself',
              text: 'About',
              onChanged: (value) {
                context.read<UserInfo>().aboutinfo(
                  newabout: aboutController.text,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
