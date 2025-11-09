import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyAbout extends StatefulWidget {
  const MyAbout({super.key});

  @override
  State<MyAbout> createState() => _MyAboutState();
}

class _MyAboutState extends State<MyAbout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          // Image with fade mask
          Container(
            margin: const EdgeInsets.only(top: 60),
            child: ShaderMask(
              shaderCallback: (rect) {
                return const LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black, Colors.transparent],
                ).createShader(
                  Rect.fromLTRB(0, 0, rect.width, rect.height),
                );
              },
              blendMode: BlendMode.dstIn,
              child: Image.asset(
                'assets/image.jpg',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,

              ),
            ),
          ),

          // Text and Button section
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.only(
              top: MediaQuery.of(context).size.height * 0.55,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Hello I am',
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Utkarsh Patel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'App Developer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 120,
                  child: TextButton(
                    onPressed: () {
                      // TODO: Add your navigation or contact logic
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Hire Me'),
                  ),
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(
                      FontAwesomeIcons.instagram,color: Colors.white,
                    )),
                    IconButton(onPressed: (){}, icon: Icon(
                      FontAwesomeIcons.linkedin,color: Colors.white,
                    )),
                    IconButton(onPressed: (){}, icon: Icon(
                      FontAwesomeIcons.twitter,color: Colors.white,
                    )),
                    IconButton(onPressed: (){}, icon: Icon(
                      FontAwesomeIcons.github,color: Colors.white,
                    )),
                    IconButton(onPressed: (){}, icon: Icon(
                      FontAwesomeIcons.facebook,color: Colors.white,
                    ))
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
