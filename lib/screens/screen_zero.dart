import 'package:flutter/material.dart';
import 'package:space/utilities/colors.dart';
import 'package:space/utilities/image_path.dart';
import 'package:space/utilities/styles.dart';

class ScreenZero extends StatelessWidget {
  const ScreenZero({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Image.asset(
            ImagePath.frame_1,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
             Positioned(left: 16,top: 300,
               child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Explore",style:AppStyles.BoldWhite45 ),
                    Text("The",style:AppStyles.BoldWhite45 ),
                    Text("Universe",style:AppStyles.BoldWhite45 )
                  ],
                ),
             ),
          Positioned(left:16,right: 10,bottom: 20,
              child: SizedBox(width: 342,height: 60,
                child: ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,alignment: Alignment.centerLeft,
                ), child: Row(
                  children: [
                    Text("Explore",style: AppStyles.BoldWhite24,)
                    ,SizedBox(width: 200,),
                    IconButton(onPressed: (){
                      Navigator.of(context).pushNamed("home");
                    }, icon: Icon(Icons.arrow_forward,color: AppColors.white,size: 30,))
                  ],
                )),
              ))



        ],
      ),
    );
  }
}
