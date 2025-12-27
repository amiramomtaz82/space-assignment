import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppStyles {
 static const TextStyle BoldWhite24 =TextStyle(fontSize: 24,fontWeight: FontWeight.normal,color: AppColors.white);

 static const TextStyle regularWhite16 =TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.white);
 static const TextStyle BoldWhite45 =TextStyle(fontSize: 45,fontWeight: FontWeight.bold,color: AppColors.white);
 static const TextStyle lightWhite16 =TextStyle(fontSize: 16,fontWeight: FontWeight.w200,color: AppColors.white);
}