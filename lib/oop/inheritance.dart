// class Person{
//   int id ;
//   String name;
//   Person(this.name,this.id);
//   view(){
//     print("name: $name");
//     print("id: $id");
//   }
// }
//
// class A extends Person{
//   String phone ;
//   A(String name ,int id, this.phone):super(name,id);
//
//   @override
//   view() {
//     super.view();
//     print("phone: $phone");
//   }
// }
//
// void main(){
//   A a =A("Mohamed", 1, "01285947399");
//   a.view();
//
// }

import 'dart:io';

class Shape{

  double height;
  double width;
  Shape(this.width,this.height);

   void draw(){}
  double calculateArea(){
     return 0;
  }

  void view() {
    print("Area = ${calculateArea()}");
    draw();
    print("###############################");
  }

}


class Rectangle extends Shape{
  // Rectangle({required double width ,required double height}):super(width,height);
  Rectangle(super.width, super.height);

  @override
  double calculateArea() {
    return width * height;
  }

  @override
  draw() {
    for (int i = 0; i < height; i++) {
      for (int j = 0; j < width; j++) {
        stdout.write("* ");
      }
      print("");
    }
  }

}

class Triangle extends Shape{
  // Rectangle({required double width ,required double height}):super(width,height);
  Triangle(super.width, super.height);

  @override
  double calculateArea() {
    return 0.5*(width * height);
  }

  @override
  draw() {
    for (int i = 1; i <= height; i++) {
      for (int j = 1; j <= i; j++) {
        stdout.write("* ");
      }
      print("");
    }
  }

}

void main(){
  Rectangle r =Rectangle(3,3);
  r.view();
  Triangle t=Triangle(3,3);
  t.view();
}