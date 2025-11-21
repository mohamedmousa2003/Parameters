import 'after_solid.dart';

void main() {
  Employee emp = Employee(
    name: "Mohamed",
    nationalID: "123456789",
    gender: "Male",
  );

  VacationManager vacationManager = VacationManager();
  PermissionManager permissionManager = PermissionManager();
  EmployeeView view = EmployeeView();

  vacationManager.takeVacation(emp, 20);
  permissionManager.takePermission(emp, 25);

  view.viewDetailed(emp);
}
