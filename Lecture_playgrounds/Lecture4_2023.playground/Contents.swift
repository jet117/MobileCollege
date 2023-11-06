// Continue with functions
//func ticketMasterPrice(faceValue: Double) -> Double {
//    return faceValue * 1.3
//}

func printTicketMasterPrice(faceValue: Double) {
    print("Tickets are going for \(ticketMasterPrice(faceValue: faceValue))")
}
//let ticketMasterSalePrice = ticketMasterPrice(faceValue: 53.0)
//print("Tickets are going for \(ticketMasterSalePrice)")
ticketMasterPrice(faceValue: 30.0)
printTicketMasterPrice(faceValue: 24.5)

//multiple arguments
//can use default values to define two functions in 1!
func ticketMasterPrice(faceValue: Double, isPopular: Bool = false) -> Double {
    if isPopular {
        return faceValue * 2
    }
    return faceValue * 1.3
}
ticketMasterPrice(faceValue: 30.0)
//(Double) -> Double
ticketMasterPrice(faceValue: 35.0, isPopular: true)
//(Double, Bool) -> Double

//arguments are immutable: can't change their value
//func sayHello(to: String) {
////    to = "Sammy"
//    // instead do this
//    var newTo = to
//    newTo = "Sammy"
//}

//removing argument label

func isHydrated(_ waterAmount: Double) -> Bool {
    switch waterAmount {
    case ..<20:
        return false
    default:
        return true
    }
}
//function type is (Double) -> Bool

isHydrated(30.5)
var _ = "hello"

func sayHello(toCustomersWithFullName to: String) -> String {
    print("Hello \(to)! Welcome to our store")
    return "Hello \(to)! Welcome to our store"
}


let greeting = sayHello(toCustomersWithFullName: "Christina Campbell")
print(type(of: greeting))

//Function type: the arguments type -> Return type
//Ex: sayHello : (String) -> String


//Enums: defining a concrete subset of cases as a new datatype

enum ArithemticOperation {
    case plus
    case minus
    case multiple
    case division
}

func calculate(firstParamter: Double, secondParameter: Double, usingOperator: ArithemticOperation) -> Double{
switch (usingOperator){
case .plus:
return firstParamter + secondParameter;
case .minus:
return firstParamter - secondParameter;
case .multiple:
return firstParamter * secondParameter;
case .division:
return firstParamter / secondParameter;
    
}
}

calculate(firstParamter: 12.4, secondParameter: 4.3, usingOperator: .minus)

//Raw values let you set a specific Data type value equal to your enum case
enum LetterGrade: String {
    case A = "Excellent"
    case B = "Great Job"
    case C = "Good job"
    case D = "Needs Improvement"
    case F = "Failure"
}

let name = (firstName: "Chrsitina", lastname: "Campbell")

func printGradeMessage(grade: LetterGrade) {
    print(grade.rawValue)
}

printGradeMessage(grade: .A)
printGradeMessage(grade: .D)

//associated values: each case has a different data type/value associated with it
enum Pet{
    case name(String)
    case age(Int)
    case type(String)
}

let puppyAge = Pet.age(13)
type(of: puppyAge)
let puppyName = Pet.name("Penny")
let puppyType: Pet = .type("dog")

switch puppyAge {
case .type(let type):
    print("Your pet is a \(type)")
case .name(let name):
    print("Your pet's name is \(name)")
case .age(let age):
    print("Your pet is \(age) weeks old")
}


//structs: let's us create a custom data type with properties and functions
struct PetStruct {
    var name: String
    var age: Int
    let type: String
    
    func isPuppy() -> Bool {
        if age < 24 {
            return true
        }
        return false
    }
}
var puppy = PetStruct(name: "Penny", age: 13, type: "dog")
puppy.age = 36
puppy.age
puppy.name
puppy.type
puppy.isPuppy()

//clsoures: nameless block of code

struct Student{
    var name: String
    var swiftScore: Int
    var kotlinScore: Int
}
var alan = Student.init(name: "Alan", swiftScore: 100, kotlinScore: 25)
var chrissy = Student.init(name: "Chrissy", swiftScore: 25, kotlinScore: 100)
var susan = Student.init(name: "Susan", swiftScore: 60, kotlinScore: 60)

let students = [alan, chrissy, susan]
//The below function provides sort criteria
//func sortStudents(firstStudent: Student, secondStudent: Student)->Bool{
//    if (firstStudent.kotlinScore > secondStudent.kotlinScore){
//        return true;
//    }
//    return false;
//}
////option 1: pass in a function
//students.sorted(by: sortStudents(firstStudent:secondStudent:))
//but we're never going to use that function again; so why not use a closure?
students.sorted(by: {
    (firstStudent: Student, secondStudent: Student) -> Bool in
    if firstStudent.kotlinScore > secondStudent.kotlinScore {
        return true
    } else {
        return false
    }
})

var grades = [54,100,60,45,32]
grades = grades.sorted{$0 < $1}
print(grades)
