void main() {

 print(addPositionalParameters(3,4));
 print("###########################");

 //? Optional Positional Parameters
 print(addOptionalPositionalParameters(1,2 ,3));
 print("###########################");
 print(addOptionalPositionalParameters(1,2 ,3,5));
 print("###########################");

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

