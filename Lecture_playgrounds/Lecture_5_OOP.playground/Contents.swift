//Classes: blueprint for custom objects where we can define common properties and behaviors

class Student {
    var isAttending: Bool
    var grade: Double = 0.0
    var name: String
    
    init(name: String, isAttending: Bool) {
        self.name = name
        self.isAttending = isAttending
    }
    
    func addAttendancePoints() {
        if self.isAttending {
            self.grade+=2.0
        }
    }
    
    func addTestGrade(newGrade: Double) {
        self.grade += newGrade
    }
}

//Object: an instance of a class
let student1 = Student(name: "Christina Campbell", isAttending: true)
print(student1.name)
student1.grade = 90.5
print(student1.grade)
student1.addAttendancePoints()
student1.addTestGrade(newGrade:90)
print(student1.grade)
let student2 = Student(name: "Tom Ellis",isAttending: false)
print(student2.name)

print("Hello \(student1.name)!\nYour grade is: \(student1.grade)\n")


//Encapsulation: making properties or functions only accessible from within the class definition using the keyword private
class Pet {
    var name: String
    var weight: Double
    private var isVaccinated: Bool = false
    var age: Int
    
    init(name: String, weight: Double, age: Int) {
        self.name = name
        self.weight = weight
        self.age = age
    }
    
    func getVacinationStatus() -> String {
        if self.isVaccinated {
            return "Your pet is vaccinated"
        }
        return "Your pet is not yet vaccinated, please schedule an appointment"
    }
    
    func scheduleVaccinationAppointment() {
        self.isVaccinated = true
    }
    
    func checkup() {
        self.age = updateAge()
        self.weight = updateWeight()
    }
    
    private func updateWeight() -> Double {
        return self.weight + 3
    }
    
    private func updateAge() -> Int {
        return self.age + 4
    }
}

let penny = Pet(name: "Penny", weight: 14.5, age: 8)
penny.getVacinationStatus()
penny.scheduleVaccinationAppointment()
penny.getVacinationStatus()
penny.checkup()

//Inheritence: ability to pass on properties and behaviors to a subclass
class Dog: Pet {
    var isNeutered: Bool = false
    var breed: String
    init(name: String, weight: Double, age: Int, breed: String) {
        self.breed = breed
        super.init(name: name, weight: weight, age: age)
    }
    
    func isTrained() -> String {
        return "Not trained enough"
    }
}

//
let clipper = Dog(name: "clipper", weight: 60.4, age: 36, breed: "Big red dog")
clipper.getVacinationStatus()
clipper.isTrained()


//Polymorphism

//method overloading: ability to have multiple methods with the same function name but different expected arguments

class Cat: Pet {
    func setNature(description: String) {
        print(description)
    }
    func setNature() {
        print("I'm not sure yet it's a new pet")
    }
    override func checkup() {
        // call to super class is optional
//        super.checkup()
        setNature()
    }
    func scheduleVaccinationAppointment(date: String) {
        print("\(date)")
        super.scheduleVaccinationAppointment()
    }
}

let timmy = Cat(name: "timmy", weight: 21, age: 24)
timmy.setNature(description: "He is shy")
timmy.setNature()
timmy.checkup()
