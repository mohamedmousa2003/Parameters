class Employee {
  String name;
  String nationalID;
  String gender;

  int availableVacations;
  int availablePermissionHours;
  double actualSalary;

  Employee({
    required this.name,
    required this.nationalID,
    required this.gender,
    this.availableVacations = 15,
    this.availablePermissionHours = 20,
    this.actualSalary = 1500,
  });
}


class VacationManager {
  static double deductionPerDay = 85.5;

  void takeVacation(Employee emp, int days) {
    emp.availableVacations -= days;

    if (emp.availableVacations < 0) {
      int extraDays = -emp.availableVacations;
      emp.actualSalary -= extraDays * deductionPerDay;
      emp.availableVacations = 0;
    }
  }
}

class PermissionManager {
  static double deductionPerHour = 15.5;

  void takePermission(Employee emp, int hours) {
    emp.availablePermissionHours -= hours;

    if (emp.availablePermissionHours < 0) {
      int extraHours = -emp.availablePermissionHours;
      emp.actualSalary -= extraHours * deductionPerHour;
      emp.availablePermissionHours = 0;
    }
  }
}

class EmployeeView {
  void view(Employee emp) {
    print("Name: ${emp.name}");
    print("National ID: ${emp.nationalID}");
    print("Actual Salary: ${emp.actualSalary}");
  }

  void viewDetailed(Employee emp) {
    view(emp);
    print("Available Vacations: ${emp.availableVacations}");
    print("Available Permission Hours: ${emp.availablePermissionHours}");
    print("Gender: ${emp.gender}");
  }
}

