enum Skill { FLUTTER, DART, OTHER }

class Employee {
  String _name;
  double _baseSalary;
  List<Skill>? _skills;
  Address? _address;
  int _yearsOfExperience;

  Employee(this._name, this._baseSalary, [this._address, this._skills, this._yearsOfExperience = 0]);
  Employee.mobileDeveloper({required String name, required double baseSalary, Address? address, int yearsOfExperience= 0}):
    _name = name,
    _baseSalary = baseSalary,
    _address = address,
    _yearsOfExperience = yearsOfExperience,
    _skills =[Skill.FLUTTER, Skill.DART];

  Employee.other({required String name, required double baseSalary, Address? address, int yearsOfExperience= 0}):
    _name = name,
    _baseSalary = baseSalary,
    _address = address,
    _yearsOfExperience = yearsOfExperience,
    _skills =[Skill.OTHER];
  
  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill>? get skills => _skills;
  Address? get address => _address;
  int get yearsOfExperience => _yearsOfExperience;

  double experienceBonus() => _yearsOfExperience * 4000;

  double skillBonus(){
    double bonus = 0;
    if(_skills != null){
      for (var skill in _skills!){
        switch (skill) {
          case Skill.FLUTTER:
            bonus += 5000;
            break;
          case Skill.DART:
            bonus += 3000;
          break;
          case Skill.OTHER:
            bonus += 1000;
          break;
        }
      }
    }
    return bonus;
  }

  void printDetails() {
   print(
    "Salary Specification:\n"
    "\t Each year of experience adds \$${experienceBonus()}"
    );
    if(_skills !=null){
    print("\t TotalBonus:\$${skillBonus()}");
    }
  }
}

class Address {
  int _street;
  String _city;
  int _zipCode;
  
  Address(this._street, this._city, this._zipCode);

  int get street => _street;
  String get city => _city;
  int get zipCode => _zipCode;
}


void main() {
  var emp1 = Employee('Sokea', 40000);
  emp1.printDetails();

  var emp2 = Employee('Ronan', 45000);
  emp2.printDetails();

  var emp3 = Employee.mobileDeveloper(name :'Ronan',baseSalary:  45000, yearsOfExperience:  5);
  emp3.printDetails();

  var emp4 = Employee.other(name :'Ronan',baseSalary:  45000, yearsOfExperience:  1);
  emp4.printDetails();
}
