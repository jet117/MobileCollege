// string concatenation: combining string variables

var firstName = "Christina"
var lastName = "Campbell"
var intro = "Hi my name is "
//intro += firstName
//intro += " "
//intro += lastName
//print(intro)
//
////interpolation: accessing variables within a string
//print("Hi my name is \(firstName) \(lastName)")
//let age = 25
//print("I am \(age) years old")
//
////tuples: a way to group common data together
//var name = ("Christina", "Campbell", 25)
//print("Hi my name is \(name.0) \(name.1)")
//var bio = (firstName: "Christina", lastName: "Campbell", age: 25)
//print("Hi my name is \(bio.firstName) \(bio.lastName), and I am \(bio.age)")
//print("Hi my name is \(bio.0) \(bio.1), and I am \(bio.2)")
//var userBios = [bio]
//userBios.append(bio)

//example: a form where we're having users register to vote
/**
 we need to get:
 - name
 - address
 - birthday
 */
//var name = "tom smith"
//var address = "1234 main st"
//var birthday = "02/08/1998"

// instead of separate variables, can use a tuple to keep common data stored together

//collections continued
//dictionaries: key-value pairs; unordered; type-safe

//var gradebook = ["tom": 90, "john": 75, "sally": 87]
//print(gradebook.keys)
//print(gradebook.values)
//gradebook["sammy"] = 94
//print(gradebook)
//gradebook["sammy"] = 91
//print(gradebook)
//gradebook.removeValue(forKey: "tom")
//print(gradebook)


//Conditional statements

var temp = 31.0
var percipitation = 0.0
//if temp <= 32.0 && percipitation > 0.0 {
//    print("Prepare for a freeze!")
//    print("It's going to snow")
//} else if  temp <= 32.0 && percipitation == 0.0  {
//    print("Prepare for a freeze!")
//}

temp = 73.0
//if temp <= 32.0 {
//    print("Prepare for the freeze")
//} else if temp > 32.0 && temp < 70.0 {
//    print("Bring a jacket")
//} else if temp > 70.0 && temp < 90.0 {
//    print("It's a perfect day")
//} else {
//    print("Drink lots of water, it's hot")
//}
//
//switch temp {
//case ...32.0:
//    print("Prepare for the freeze")
//case 32.0...70.0, 70.0...80.0:
//    print("Bring a jacket")
//    fallthrough
//case 70.0...90.0:
//    print("It's a perfect day")
//default:
//    print("Drink lots of water, it's hot")
//}


//loops

//while loop

var counter = 0
while counter < 10 {
    print (counter)
    counter += 1
}

var isCarRunning = true
var lightsOn = false

while isCarRunning {
    lightsOn = true
    //nfjknvfjkfnk
    isCarRunning = false
}
lightsOn = false

print("counter value \(counter)")

//counter = 0
//repeat {
//    print (counter)
//    counter += 1
//} while counter < 10
////for loop
//
//var groceries = ["eggs","peanut butter", "jelly"]
//
//for item in groceries {
//    print(item)
//}
//
//for index in 7..<11 {
//    print(index)
//}
//
//for index in stride(from: 2, to: 11, by: 3) {
//    print (index, terminator: ", ") }
//print()
////Stride through
//for index in stride(from: 3, through: 11, by: 2) {
//print (index, terminator: ", ") }

//function: reusable block of code

func circleArea(radius: Double) -> Double {
    let pi = 3.14
    return pi*radius*radius
}

let area1 = circleArea(radius: 3)
let area2 = circleArea(radius: 7)
var totalArea = area1 + area2


func greeting(firstName: String, middleName: String = "", lastName: String)-> String {
    return "Hello \(firstName) \(middleName) \(lastName), welcome to my home"
}

let welcomeMessage = greeting(firstName: "christina", lastName: "campbell")
let welcomeMessage2 = greeting(firstName: "christina", middleName: "nicole", lastName: "campbell")
