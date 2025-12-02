import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/view/dashboard.dart';
import 'package:flutter_app/view/home_screen.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:flutter_app/widgets/utlis/custom_textfield.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  String? selectedGender;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() {
        dobController.text =
        "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      if (selectedGender == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select your gender")),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70), // AppBar height
        child: AppBar(
          backgroundColor: Colors.blueAccent,
          elevation: 1,
          centerTitle: true,
          automaticallyImplyLeading: false,
          toolbarHeight: 50, // ⬅ smaller toolbar height

          leadingWidth: 40, // width of the leading widget
          leading: GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Dashboard(),));
            },
            child: Transform.translate(
              offset: const Offset(8, 0), // moves container to the left
              child: Container(
                width: 32,             // small white circle
                height: 32,
                padding: const EdgeInsets.all(6), // internal padding
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back,
                    size: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),


          title: Text(
            "Setting",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Colors.white,
            ),
          ),

          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Image.asset(
                "assets/icons/bell.png",
                width: 20,
                height: 20,
              ),
            ),
          ],
        ),
      ),


      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 👤 User Name
                CustomTextField(
                  placeholder: "Enter your name",
                  controller: nameController,
                  prefixIcon: const Icon(CupertinoIcons.person, color: Colors.blueAccent),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 📧 Email
                CustomTextField(
                  placeholder: "Enter your email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(CupertinoIcons.mail, color: Colors.blueAccent),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return "Please enter a valid email";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 📞 Phone Number
                CustomTextField(
                  placeholder: "Enter your phone number",
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(CupertinoIcons.phone, color: Colors.blueAccent),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your phone number";
                    }
                    if (!RegExp(r'^\d{10,15}$').hasMatch(value)) {
                      return "Enter a valid phone number";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 🎂 Date of Birth
                GestureDetector(
                  onTap: () => _selectDate(context),
                  child: AbsorbPointer(
                    child: CustomTextField(
                      placeholder: "Select your date of birth",
                      controller: dobController,
                      prefixIcon: const Icon(CupertinoIcons.calendar, color: Colors.blueAccent),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please select your date of birth";
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 🚻 Gender (horizontal radio)
                // 🚻 Gender (vertical layout)
                // Text("Gender", style: _labelStyle()),
                // const SizedBox(height: 6),
                // RadioListTile<String>(
                //   title: Text("Male", style: GoogleFonts.poppins(fontSize: 14)),
                //   value: "Male",
                //   groupValue: selectedGender,
                //   activeColor: Colors.blueAccent,
                //   onChanged: (value) {
                //     setState(() {
                //       selectedGender = value;
                //     });
                //   },
                // ),
                // RadioListTile<String>(
                //   title: Text("Female", style: GoogleFonts.poppins(fontSize: 14)),
                //   value: "Female",
                //   groupValue: selectedGender,
                //   activeColor: Colors.blueAccent,
                //   onChanged: (value) {
                //     setState(() {
                //       selectedGender = value;
                //     });
                //   },
                // ),


                // 💾 Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Save Changes",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _labelStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: Colors.black87,
    );
  }
}
