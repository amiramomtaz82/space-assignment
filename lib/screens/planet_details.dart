
import 'package:flutter/material.dart';
import 'package:space/utilities/colors.dart';
import 'package:space/widgets/planets.dart';

import '../utilities/image_path.dart';
import '../utilities/styles.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

class PlanetDetails extends StatefulWidget {
  final planetData;
  const PlanetDetails({super.key,this.planetData});

  @override
  State<PlanetDetails> createState() => _PlanetDetailsState();
}

class _PlanetDetailsState extends State<PlanetDetails> {
  late Flutter3DController controller;


  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    controller = Flutter3DController();
    // Optional: call playAnimation safely inside a post frame callback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.playAnimation();
    });
  }

    @override
    Widget build(BuildContext context) {
      return Scaffold(backgroundColor: AppColors.black,
          body: ListView(children: [
            Stack(
              children: [
                Image.asset(
                  ImagePath.rectangle,
                  height: 237,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 237.0, // Must match the image height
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
                  child: Text(
                      widget.planetData.name, style: AppStyles.BoldWhite24),
                ),
                Positioned(
                  bottom: 30,
                  left: 20,
                  child: Text(
                      widget.planetData.title, style: AppStyles.BoldWhite24),
                ),
                Positioned(left: 8, top: 8, child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed("home");
                  },
                  icon: Icon(
                    Icons.arrow_circle_left_sharp,
                    size: 40,
                    color: AppColors.red,
                  ),
                ),)

              ],
            )
            ,

            SizedBox(
              height: 300,
              child: Flutter3DViewer(
                controller: controller,
                src: widget.planetData.model,


              ),
            ),
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("About", style: AppStyles.BoldWhite24)
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.planetData.about, style: AppStyles.lightWhite16,),

            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Distance from Sun(km) : ",
                    style: AppStyles.regularWhite16,),
                  Text(widget.planetData.distance_from_sun,
                    style: AppStyles.regularWhite16,)
                ],
              ),
            ), Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Length of Day (hours): ",
                    style: AppStyles.regularWhite16,),
                  Text(widget.planetData.lenth_of_day,
                    style: AppStyles.regularWhite16,)
                ],
              ),
            ), Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Orbital Period (Earth years): ",
                    style: AppStyles.regularWhite16,),
                  Text(widget.planetData.orbita_period,
                    style: AppStyles.regularWhite16,)
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Radius (km): ", style: AppStyles.regularWhite16,),
                  Text(
                    widget.planetData.radius, style: AppStyles.regularWhite16,)
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Mass (kg): ", style: AppStyles.regularWhite16,),
                  Text(widget.planetData.mass, style: AppStyles.regularWhite16,)
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Gravity (m/s²): ", style: AppStyles.regularWhite16,),
                  Text(widget.planetData.gravity,
                      style: AppStyles.regularWhite16)
                ],
              ),
            ), Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    "Surface Area (km²) : ", style: AppStyles.regularWhite16,),
                  Text(widget.planetData.surface_area,
                      style: AppStyles.regularWhite16)
                ],
              ),
            )
          ],

          )
      );
    }
  }

