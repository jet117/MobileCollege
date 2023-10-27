import UIKit

var greeting = "Hello, playground"
//print(greeting)

//Commenting

//Single Line Comment 1. Define a variable that does x y and z

/*
Multi
 Line
 Comment
 */

// variables

var firstName = "Christina"
//print(type(of: firstName))
firstName = "Tina"
//Can't change the data type
//firstName = 10

//type inference vs type annotation

//type inference: not explicitly stating the data type; it gets inferred from the value it is set to
var age = 25
//print(type(of: age))
//Data types
//Ints = 25
//Doubles = 24.7
//Floats = 24.7
//Character = single letter (A)
//examples where type annotation is needed
//let temp: Float = 85.4
//print(type(of: temp))
//var letterGrade: Character = "A"
//print(type(of: letterGrade))
//letterGrade = "C"

//can choose to not set to value, but NOTE: must be given a value before variable is used. Swift does not set things = nill/null
var lastName: String
lastName = "Campbell"
var middleName: String
//print(lastName)
//lastName = "Gilbert"
//print(lastName)

var ageStr = "10"
var ageInt = Int(ageStr)

//print(temp)
//print(letterGrade)


//Arithmetics

let x = 10
let y = 25
//
//print(x+y)
//print( x-y)
//// data type matters!! This will return an integer
//print(y/x)
////can cast values to different type
//print(Double(y/x))
//print(Double(y)/Double(x))

//Modulus: gives you the remainder of your division
//print(y%x)


//Comparisons
// == checks if the values are equal to eachother
//print(y == 20)
//print(y != 23)
//print (x < y)
//print (y >= x)

//logical operators
let isSunny = true
let isRaining = false
//AND
if !(isSunny && isRaining) {
    print("what weird weather we're having")
}

//OR
if (isSunny || isRaining) {
    print("strange weather")
}

var scoredPercentage = 60.3
var passingPercentageCoreExam = 70.0
var passingPercentageSecondaryExam = 60.0
var coreExam = false
//scoredPercentage = 50

if ((coreExam && (scoredPercentage >= passingPercentageCoreExam)) || (!coreExam && (scoredPercentage >= passingPercentageSecondaryExam))) {
    print("Congrats")
}

//assignment operators
var a = 10
//a = a + 5
a += 5
//a = a -2
a -= 2
//a = a *4
a *= 4
a/=3


for int in 1...3 {
    print(int)
}

for int in 1..<5 {
    print(int)
}
//will print infinite numbers
//for int in 1... {
//    print(int)
//}


//ternary operators

let favSport = "football"

if favSport == "football" {
    print("OMG me too!!")
} else {
    print("Oh.... we have nothing in common")
}

print(favSport == "football" ? "OMG me too!!" : "Oh.... we have nothing in common")
//print(CONDITION ? TRUE_PRINT : FALSE_PRINT)


//Optionals: allowing a value to have no value
var middleInital: Character?
print(middleInital)

var myAge: Int?
myAge = 25
//force unwrapping is bad and risky!! You want to do a nil check first
//var nextAge = myAge! + 1

//if myAge != nil {
//    var nextAge = myAge! + 1
//}
//give it an option value
//var nextAge = (myAge ?? 0) + 1
print(type(of: myAge))
//best way!!
if var myAge = myAge {
    print(myAge)
    print(type(of: myAge))
    var nextAge = age + 1
}


//Collections

//Arrays: 0 index based; ordered; type safe
var groceries  = ["bread", "eggs", "butter"]
groceries.append("lettuce")
groceries.remove(at: 1)
groceries.append("bread")
print(groceries)
//type safe: can only add strings to a string array
print(type(of: groceries))

//Sets: unique elements, unordered, type safe
var music: Set = ["hip hop", "jazz", "country"]
type(of: music)
music.insert("hip hop")
for item in music {
    print(item)
}
















