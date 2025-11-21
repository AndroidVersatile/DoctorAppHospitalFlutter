import 'package:flutter/material.dart';

class ContactUsActivity extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFF0590D1)), // Assuming colorPrimary
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          "Contact Us",
          style: TextStyle(
            color: Color(0xFF0590D1),
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins', // Assuming Poppins font
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Background Image
            Container(
              width: double.infinity,
              height: 180,
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/ic_background_contact_us.png'), // Replace with your asset
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // App Name
            Padding(
              padding: EdgeInsets.all(5),
              child: Text(
                "App Name", // Replace with actual app name
                style: TextStyle(
                  color: Color(0xFF0590D1),
                  fontSize: 22,
                  fontFamily: 'Poppins', // SemiBold
                ),
                textAlign: TextAlign.center,
              ),
            ),
            // Description
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: Text(
                "We are friendly people who love to talk.\nSo go ahead and contact us.",
                style: TextStyle(
                  color: Color(0xFF0590D1),
                  fontSize: 11,
                  fontFamily: 'Poppins',
                ),
                textAlign: TextAlign.center,
              ),
            ),
            // Email Section
            Container(
              margin: EdgeInsets.only(left: 20, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/ic_contactus_mail.png', // Replace with your asset
                        width: 35,
                        height: 35,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Email-Id",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 45, top: 5),
                    child: Text(
                      "contact@example.com", // Replace with actual email
                      style: TextStyle(
                        color: Color(0xFF5C5252),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Website Section
            Container(
              margin: EdgeInsets.only(left: 20, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/ic_contact_web.png', // Replace with your asset
                        width: 35,
                        height: 35,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Website",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 45, top: 5),
                    child: Text(
                      "www.example.com", // Replace with actual website
                      style: TextStyle(
                        color: Color(0xFF5C5252),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Mobile and Location are hidden (visibility="gone"), so omitted
          ],
        ),
      ),
    );
  }
}