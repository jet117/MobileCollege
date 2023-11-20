//Classes
import UIKit
class Car {
    var color: String
    var model: String
    init(color: String, model: String) {
        self.color = color
        self.model = model
    }
}

let mazda = Car(color: "black", model: "Mazda 3")


//Encapsulation: hiding variables and methods from being used outside of your class

class Student {
    private var grade: Double = 0.0
    var name: String
    
    init(name: String) {
        self.name = name
    }
    
    func addGrade(newGrade: Double) -> Double {
        self.grade += newGrade
        addExtraCredit()
        return self.grade
    }
    
    private func addExtraCredit() {
        self.grade += 5
    }
}

let christina = Student(name: "christina")

//Polymorphism:
/*
Term comes from biology, and in computer science it generally means the ability of ONE variable or ONE function to have different characteristics (morph) at differnt TIMES.

*/



// Compile time Polymorphism

// Function Overloading

class Holiday {
    var date: Date
    var name: String
    init(date: Date, name: String) {
        self.date = date
        self.name = name
    }

    func printMessage() {
        print("On \(self.date.description) there is the holiday \(self.name)")
    }
}

//extensions: add functionality after class is defined
extension Holiday {
    func newMessage() {
        print("Happy \(self.name) day!")
    }
}

extension String {
    func printMessage() {
        print("This is my custom message")
    }
}

var testOutExtension = "Hello"
testOutExtension.printMessage()

class AmericanHolidays: Holiday {
    func printMessage(description: String) {
        print("On \(self.date.description) there is the holiday \(self.name), which celebrates \(description)")
    }
    
    override func printMessage() {
        print("On \(self.date.description) there is the holiday \(self.name) celebrated in America.")
    }
}

let thanksgiving = Holiday(date: Date(), name: "Thanksgiving")
thanksgiving.printMessage()
let fourthOfJuly = AmericanHolidays(date: Date(), name: "4th of july")
thanksgiving.newMessage()
fourthOfJuly.printMessage()
fourthOfJuly.printMessage(description: "America's independence")


// Runtime Polymorphism -- arises as an intentional byproduct of inheritance and/or abstraction


//Protocols: define functions and variables as a set of rules, but don't define how they should work
protocol Animal {
    var name: String { get }
    var type: String { get set }
    var weight: Double {get set}
    func printStatement()
    func addWeight() -> Double
}

extension Animal {
    func printStatement() {
        print("This is an animal")
    }
}

class Dog: Animal {
    var name: String
    
    var type: String
    
    var weight: Double
    init(name: String, type:String, weight: Double) {
        self.weight = weight
        self.name = name
        self.type = type
    }
    
    func printStatement() {
        print("This \(self.type)'s name is \(self.name) and they weigh \(self.weight) pounds")
    }
    
    func addWeight() -> Double {
        self.weight += 3
        return self.weight
    }
}

class Cat: Animal {
    var name: String
    
    var type: String
    
    var weight: Double
    var isNice: Bool = false
    
    init(name: String, type: String, weight: Double) {
        self.name = name
        self.type = type
        self.weight = weight
    }
    
    func printStatement() {
        print("This is a cat")
    }
    
    func addWeight() -> Double {
        self.weight += 1
        return self.weight
    }
    func newCatFunction() {
        print("meow")
    }
}

/*
 Pros of POP:
 - you can conform to multiple protocols at once
 - you don't have to define default functionality in a parent class that are just going to get overridden
 - allows for abstraction
 https://www.geeksforgeeks.org/difference-between-oop-and-pop/

*/


//Abstraction: hiding unnecessary properties or values from the user

let cat = Cat(name: "tom", type: "cat", weight: 12.5)
cat.printStatement()
cat.
let cat2: Animal = Cat(name: "timmy", type: "cat", weight: 25.4)
cat2.

/*
 Sounds similar to encapsulation
 
Main differences:
 
 Encapsulation: Information hiding. Think of a single object with some public and some private methods.
 
 Abstraction: Implementation hiding. Can involve several classes, whereby we "decouple" the usage of a class functionality from its implementation.

One dev may specify a usage while another dev chooses between several class options that conform to that requirement.
 
 */


// Why important?

// Allows for elegant, simple systems which keep complexity isolated to specific classes.

// Allows for developer collaboration across frameworks. In iOS we see this pattern a lot wherein Apple might give us a framework and specify a "protocol" or a blueprint that they will be calling. Then without any direct communication they allow us as iOS developers to choose which class to "plug" into this pattern without Apple having to know about it.




