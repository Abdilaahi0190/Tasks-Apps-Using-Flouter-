import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyContact extends StatelessWidget {
  const MyContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Card(
          child: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: const Color.fromARGB(255, 0, 133, 5),
            fontWeight: FontWeight.bold,
          ),
        ),
        title: Column(
          children: [
            Text(
              "Help & Support",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            Text(
              'Get assistance',
              style: TextStyle(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 20, left: 15, right: 15),
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            height: 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 173, 3, 159),
                  Color.fromARGB(255, 106, 151, 0),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),

            child: Row(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: const Color.fromARGB(117, 74, 62, 82),
                  ),
                  child: Icon(
                    Icons.call,
                    size: 40,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Need Some Help?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "We are happy to help you anytime",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 20, left: 15, right: 15),
            width: double.infinity,
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: Card(
                        color: const Color.fromARGB(171, 199, 250, 216),
                        // elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Image.asset(
                            'assets/typing.png',
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Support Options",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                InkWell(
                  onDoubleTap: () {},
                  borderRadius: BorderRadius.circular(10),

                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    height: 110,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(193, 255, 255, 255),
                      border: Border.all(
                        color: const Color.fromARGB(121, 195, 191, 191),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(94, 207, 110, 110),
                          ),
                          child: const Icon(
                            Icons.call,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Phone Support",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Call our helpline for immediate\nassistance",
                              style: TextStyle(
                                color: Colors.grey,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(94, 207, 110, 110),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InkWell(
                  onDoubleTap: () {},
                  borderRadius: BorderRadius.circular(10),

                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    height: 110,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(193, 255, 255, 255),
                      border: Border.all(
                        color: const Color.fromARGB(121, 204, 191, 191),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: const Color.fromARGB(255, 207, 232, 255),
                          ),
                          child: Icon(
                            Icons.email,
                            color: const Color.fromARGB(232, 10, 152, 218),
                            size: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email Support",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "send us your queries via email",
                              style: TextStyle(
                                color: Colors.grey,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: const Color.fromARGB(255, 207, 232, 255),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromARGB(255, 31, 178, 247),
                            size: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InkWell(
                  // onTap: () {},
                  onDoubleTap: () {},
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    height: 110,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(193, 255, 255, 255),
                      border: Border.all(
                        color: const Color.fromARGB(121, 204, 191, 191),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: const Color.fromARGB(94, 174, 250, 199),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Image.asset(
                              'assets/whatsapp.png',
                              width: 30,
                              height: 30,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "WhatApps Chat",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "chat with us directly on WhatsApp",
                              style: TextStyle(
                                color: Colors.grey,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: const Color.fromARGB(94, 174, 250, 199),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_ios,
                            color: Color.fromARGB(255, 60, 244, 54),
                            size: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(20),
            width: double.infinity,
            height: 200,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: const Color.fromARGB(193, 255, 255, 255),
              border: BoxBorder.all(
                color: const Color.fromARGB(121, 204, 191, 191),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color.fromARGB(255, 207, 232, 255),
                      ),
                      child: Icon(
                        Icons.info,
                        color: const Color.fromARGB(255, 52, 163, 255),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Support Information',
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 13),
                Column(
                  children: [
                    Text(
                      'Need help? Our support team is available 24/7 to assist you with any questions or issues. Contact us anytime for prompt, friendly service.',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 82, 73, 73),
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_filled,
                          color: const Color.fromARGB(255, 82, 73, 73),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Response time: within 24/7',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 82, 73, 73),
                            fontFamily: GoogleFonts.poppins().fontFamily,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}