


// This assignment will walk us through the usage of custom types in Swift



/*
1. Create a Class that represents a car with at least 2 properties and 1 instance method

 */

//Your code here:

class Car{
    var color: String
    var model: String
    
    init(color: String, model: String){
        self.color = color
        self.model = model
    }
}





/*
 2. Create a Class that subclasses from the above Car class called Truck. Provide at least 1 more property and 1 more instance method

 */

// Your Code here:

class Truck: Car {
    var drivetrain: String
        
    init(color: String, model: String, drivetrain: String) {
        self.drivetrain = drivetrain
        super.init(color: color, model: model)
    }
}

/*
 3. Create a Protocol called Vehicle with a function drive
 
 
 */

// Your Code here:

protocol Vehicle{
    func drive()
}


/*
 4. Add an extension to the car class Car class to provide protocol conformance to the Vehicle protocol
 
 
 */
// Your code here:

extension Car: Vehicle{
    func drive() {
        print("Driving")
    }
}

/*
 
 5. Create a Struct Boat that conforms to the Vehicle protocol as well
 */
// Your code here:

struct Boat: Vehicle{
    func drive() {
        print("Sailing")
    }
    var size: String
    var type: String
}


/*
 6. Create an enum called VehicleClass that specifies 2 vehicle types, car and boat, each with an associated value of type Vehicle. Give the car type an associated value of a Car (from above), and the boat type an associated value of a Boat (from above)
 */
// Your code here:

enum vehicleClass{
    case Car(String)
    case Boat(String)
}



/*
 7. Define a variable of the enum type VehicleType. Use a switch statement to take in this vehicle variable and call the Vehicle protocol method drive(). Test this with a car enum value input and a boat enum value input
 */

// Your code here:

let myVehicle = vehicleClass.Car("camry")

switch myVehicle{
case .Car(let ):
    Car.drive()
case .Boat(let ):
    Boat.drive()
}

// confused about this one

// 8a. Create a Protocol automobile with at least 1 method

protocol Automobile{
    func driving()
}







// 8b. Create a Protocol Car with with at least 1 property and 2 methods

protocol newCar{
    var type: String { get set }
    func engine()
    func door()
}







// 9. Creat a class Truck that conforms to both Car and Automobile

class newTruck: Automobile, newCar{
    var color: String
    var type: String
    
    init(color: String, type: String){
        self.color = color
        self.type = type
    }
    
    func engine() {
        print("Engine is on")
    }
    
    func driving() {
        print("Vehicle is moving")
    }
    
    func door() {
        print("Check the doors")
    }
}







// 10a. Create a class Boat with at least 1 property and 1 function NOT defined in the automobile protocol

class boat: Automobile{
    var type: String
    
    init(type: String){
        self.type = type
    }
    
    func sailDown() {
        print("Sail down")
    }
}








// 10b. Extend the class Boat to conform to the automobile protocol

extension boat: Automobile{
    func driving() {
        print("Sailing")
    }
}
