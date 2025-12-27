import 'package:flutter/material.dart';
import 'package:space/screens/planet_details.dart';
import 'package:space/utilities/colors.dart';
import 'package:space/utilities/image_path.dart';
import 'package:space/utilities/styles.dart';

import '../widgets/planets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex =0;
  PageController controller =PageController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                ImagePath.rectangle,
                height: 274,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                height: 273.0, // Must match the image height
                decoration: BoxDecoration(

                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.1),
                      // Start with slight opacity
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 25,
                left: 150,
                right: 100,
                child: Text("Explore", style: AppStyles.BoldWhite24),
              ),
              Positioned(
                bottom: 60,
                left: 20,
                child: Text("Which Planet ", style: AppStyles.BoldWhite24),
              ),
              Positioned(
                bottom: 25,
                left: 20,
                child: Text(
                  "Would you like to explore? ",
                  style: AppStyles.BoldWhite24,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 339,
            child: PageView.builder(
              controller: controller,
              onPageChanged: (index){currentIndex=index;
                setState(() {

                });},
              itemCount: planets.length,
              itemBuilder:
                  (context, i) => Image.asset(planets[currentIndex].image, height: 330),
            ),
          ),
          SizedBox(height: 30),
          SizedBox(
            height: 43,
            width: 342,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {if (currentIndex > 0) {
    controller.previousPage(
    duration: const Duration(milliseconds: 400),
    curve: Curves.easeInOut,
    );
    }},
                  icon: Icon(
                    Icons.arrow_circle_left_sharp,
                    size: 40,
                    color: AppColors.red,
                  ),
                ),

                Text("${planets[currentIndex].name}", style: AppStyles.BoldWhite24),
                IconButton(
                  onPressed: () {

                    if (currentIndex < planets.length - 1) {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  icon: Icon(
                    Icons.arrow_circle_right_sharp,
                    size: 40,
                    color: AppColors.red,
                  ),
                ),
              ],
            ),

          ),SizedBox(height: 40,)
          ,Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,alignment: Alignment.center,
                ), child: Row(
                children: [
                Text("Explore ${planets[currentIndex].name}",style: AppStyles.regularWhite16,)
                ,SizedBox(width: 140,),
                IconButton(onPressed: (){
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) =>PlanetDetails(planetData: planets[currentIndex]),));

                }, icon: Icon(Icons.arrow_forward,color: AppColors.white,size: 30,))
                    ],
                  ),
                ),
          )
  ])
    );
  }
}
