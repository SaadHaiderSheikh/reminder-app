import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/Auth/login_screen.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:google_fonts/google_fonts.dart';

// Import the Terms & Conditions screen
import '../widgets/utlis/terms_and_conditions_screen.dart';
import 'dashboard.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {
      'icon': CupertinoIcons.phone,
      'title': 'Contact Us',
    },
    {
      'icon': CupertinoIcons.exclamationmark_circle,
      'title': 'Report Problem',
    },
    {
      'icon': CupertinoIcons.doc_text,
      'title': 'Terms & Conditions',
    },
    {
      'icon': CupertinoIcons.lock_shield,
      'title': 'Privacy & Policy',
    },
    {
      'icon': CupertinoIcons.question_circle,
      'title': 'FAQ & Support',
    },
    {
      'icon': CupertinoIcons.arrowshape_turn_up_left,
      'title': 'Logout',
    },
  ];

  void handleMenuTap(BuildContext context, String title) {
    if (title == 'Terms & Conditions') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const TermsAndConditionsScreen(),
        ),
      );
    } else if (title == 'Logout') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Logout',
            style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: GoogleFonts.montserrat(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: GoogleFonts.montserrat(),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                // TODO: Add your logout logic here
                // Example: clear user session and navigate to login
                Navigator.push(context,MaterialPageRoute(builder: (context) => LoginScreen(),));
              },
              child: Text(
                'Logout',
                style: GoogleFonts.montserrat(color: Colors.red),
              ),
            ),
          ],
        ),
      );
    } else {
      // Handle other menu items
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title tapped')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,  appBar: PreferredSize
      (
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
          "Profile",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
    ),

        body: Padding(
        padding: const EdgeInsets.all(screenPadding),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile info
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage('assets/images/avatar.jpg'),
              ),
              title: Text(
                'John Doe',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                'johndoe@example.com',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      'assets/icons/call.png',
                      width: 20,  // smaller
                      height: 20, // smaller
                    ),
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      'assets/icons/whatsapp.png',
                      width: 20,
                      height: 20,
                    ),
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      'assets/icons/delet.png',
                      width: 20,
                      height: 20,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu options
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), // smaller padding
                    leading: Icon(
                      item['icon'],
                      color: const Color(0xFF2F80ED), // blue color
                      size: 20, // smaller icon
                    ),
                    title: Text(
                      item['title'],
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                        fontSize: 14, // smaller font
                      ),
                    ),
                    trailing: const Icon(
                      CupertinoIcons.chevron_forward,
                      size: 14, // smaller chevron
                      color: Colors.grey,
                    ),
                    onTap: () => handleMenuTap(context, item['title']),
                  );
                },
              ),
            ),


          ],
        ),
      ),
    );
  }
}
