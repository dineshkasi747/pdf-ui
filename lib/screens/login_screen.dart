import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5DBFE), // Soft light purple matching index2.html
      body: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: 440,
            height: 956,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // 1. High-Fidelity Background Backdrop
                Positioned(
                  left: -1,
                  top: 92,
                  width: 441,
                  height: 864,
                  child: Image.asset(
                    'assets/login/142_545.png',
                    fit: BoxFit.fill,
                  ),
                ),

                // 2. Main Welcome Text & Header Title
                const Positioned(
                  left: 92,
                  top: 74,
                  child: Row(
                    children: [
                      Text(
                        'Welcome ',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 32.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'Back!',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 32.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF7257FF),
                        ),
                      ),
                    ],
                  ),
                ),

                const Positioned(
                  left: 110,
                  top: 122,
                  child: Text(
                    'Learn Connect. Grow Together.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                ),

                // StudySphere Logo & App Title
                Positioned(
                  left: 14,
                  top: 20,
                  width: 33,
                  height: 50,
                  child: Image.asset(
                    'assets/login/143_609.png',
                    fit: BoxFit.contain,
                  ),
                ),

                const Positioned(
                  left: 47,
                  top: 33,
                  child: Text(
                    'StudySphere',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ),

                // Language EN Dropdown
                Positioned(
                  left: 365,
                  top: 40.5,
                  width: 11,
                  height: 8,
                  child: Image.asset(
                    'assets/login/143_615.png',
                    fit: BoxFit.contain,
                  ),
                ),

                const Positioned(
                  left: 377,
                  top: 37,
                  child: Text(
                    'EN',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4E4E4E),
                    ),
                  ),
                ),

                Positioned(
                  left: 391,
                  top: 41.5,
                  width: 10,
                  height: 6,
                  child: Image.asset(
                    'assets/login/143_618.png',
                    fit: BoxFit.contain,
                  ),
                ),

                // Line Decoration
                Positioned(
                  left: 185,
                  top: 152,
                  width: 70,
                  height: 10,
                  child: Image.asset(
                    'assets/login/142_580.png',
                    fit: BoxFit.contain,
                  ),
                ),

                // Scenery Illustrations
                Positioned(
                  left: -1,
                  top: 237,
                  width: 441,
                  height: 287,
                  child: Image.asset(
                    'assets/login/142_556.png',
                    fit: BoxFit.fill,
                  ),
                ),

                Positioned(
                  left: -15,
                  top: 13,
                  width: 469,
                  height: 704,
                  child: Image.asset(
                    'assets/login/142_553.png',
                    fit: BoxFit.fill,
                  ),
                ),

                // White Login Card Container
                Positioned(
                  left: 37,
                  top: 550,
                  width: 365,
                  height: 215,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCFBFE),
                      borderRadius: BorderRadius.circular(18.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          offset: const Offset(0, 4),
                          blurRadius: 4.0,
                        ),
                      ],
                    ),
                  ),
                ),

                // Text on top of the card
                const Positioned(
                  left: 37,
                  top: 585.5,
                  width: 365,
                  child: Center(
                    child: Text(
                      'Sign in to continue',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                const Positioned(
                  left: 37,
                  top: 621.5,
                  width: 365,
                  child: Center(
                    child: Text(
                      'Access your account and explore\namazing opportunities',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15.0,
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),

                // Interactive Login Button (Google Continue)
                Positioned(
                  left: 67,
                  top: 673.5,
                  width: 305,
                  height: 56,
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/branches');
                      },
                      borderRadius: BorderRadius.circular(28.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28.0),
                          border: Border.all(
                            color: const Color(0xFFDCDCDC),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/login/142_564.png',
                              width: 24,
                              height: 24,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14.0,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Security lock icon and footer
                Positioned(
                  left: 127,
                  top: 784,
                  width: 32,
                  height: 24,
                  child: Image.asset(
                    'assets/login/142_584.png',
                    fit: BoxFit.contain,
                  ),
                ),

                const Positioned(
                  left: 169,
                  top: 786,
                  child: Text(
                    'Secure & trusted login',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ),

                const Positioned(
                  left: 37,
                  top: 808,
                  width: 365,
                  child: Center(
                    child: Text(
                      'We never share your data with anyone',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.0,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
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
}
