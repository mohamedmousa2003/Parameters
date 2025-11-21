class Employee {

  // ---------- Static Attributes ----------
  static double salary = 1500;
  static double deductionPerDay = 85.5;
  static double deductionPerHour = 15.5;

  // ---------- Instance Attributes ----------
  late String name;
  late String nationalID;
  late String gender;

  int availableVacations = 15;
  int availablePermissionHours = 20;

  late double actualSalary;

  // ---------- Constructor ----------
  Employee(this.name, this.nationalID, this.gender) {
    actualSalary = salary;
  }

  // ---------- View Methods ----------
  void view() {
    print("Name: $name");
    print("National ID: $nationalID");
    print("Actual Salary: $actualSalary");
  }

  void viewDetailed() {
    view();
    print("Available Vacations: $availableVacations");
    print("Available Permission Hours: $availablePermissionHours");
    print("Gender: $gender");
  }

  // ---------- Vacation Logic ----------
  void takeVacation(int days) {
    availableVacations -= days;

    if (availableVacations < 0) {
      int extraDays = -availableVacations;
      actualSalary -= extraDays * deductionPerDay;
      availableVacations = 0;
    }
  }

  // ---------- Permission Logic ----------
  void takePermission(int hours) {
    availablePermissionHours -= hours;
    if (availablePermissionHours < 0) {
      int extraHours = -availablePermissionHours;
      actualSalary -= extraHours * deductionPerHour;
      availablePermissionHours = 0;
    }
  }

}
