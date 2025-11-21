import 'package:flutter/cupertino.dart';

void main() {

  debugPrint(addPositionalParameters(3,4) as String?);
 debugPrint("###########################");

 //? Optional Positional Parameters
 debugPrint(addOptionalPositionalParameters(1,2 ,3) as String?);
 debugPrint("###########################");
 debugPrint(addOptionalPositionalParameters(1,2 ,3,5) as String?);
 debugPrint("###########################");

 //? Named Parameters
  print(addOptionalNamedParameters());
  print(addOptionalNamedParameters(num2: 5,num4: 3));

}

//? Positional Parameters
int addPositionalParameters(int num1 , int num2){
  return num1 + num2;
}

//? Optional Positional Parameters
int addOptionalPositionalParameters([int num1 = 0 , int num2 = 0 , int num3 = 0 , int num4 = 0]){
  return num1 + num2 + num3 + num4;
}

//? Named Parameters
int addOptionalNamedParameters({int num1 = 0 , int num2 = 0 , int num3 = 0 , int num4 = 0}){
  return num1 + num2 + num3 + num4;
}


//? Positional Parameters

/// Optional Parameters
    // 1 ?   Optional Positional Parameters [ ]
    // 2 ?  Named Parameters { }

