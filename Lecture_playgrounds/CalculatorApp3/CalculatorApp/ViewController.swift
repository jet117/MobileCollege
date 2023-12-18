//
//  ViewController.swift
//  CalculatorApp
//
//  Created by Christina Campbell on 12/1/23.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    var isTyping = false
    var firstNumber = 0.0
    var secondNumber = 0.0
    var operation = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }
    
    @IBAction func infoClicked(_ sender: UIButton) {
        //create a variable for my new viewcontroller (infoViewController)
        //tell my current viewcontroller to show my new viewcontroller
        let infoVC = storyboard?.instantiateViewController(withIdentifier: "infoViewController")
        if let vc = infoVC {
            navigationController?.show(vc, sender: nil)
        }
    }
    //    override var shouldAutorotate: Bool {
//        return false
//    }
//
//    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
//        return .portrait
//    }
//
//    

    @IBAction func operatorClicked(_ sender: UIButton) {
        //we need to store the value in our resultLabel as our first number
        //need to reset isTyping to false
        //need to store operator as plus
        if let operatorValue = sender.titleLabel?.text {
            firstNumber = Double(resultLabel.text!)!
            isTyping = false
            operation = operatorValue
            print(firstNumber)
            print(operation)
        }
    }
    
    @IBAction func equalsIsClicked(_ sender: UIButton) {
        secondNumber = Double(resultLabel.text!)!
        switch operation {
        case "+":
            resultLabel.text = String(firstNumber + secondNumber)
        case "-":
            resultLabel.text = String(firstNumber - secondNumber)
        case "*":
            resultLabel.text = String(firstNumber * secondNumber)
        case "/":
            resultLabel.text = String(firstNumber / secondNumber)


        default:
            resultLabel.text = "0"
        }
        isTyping = false
        
    }
    
    @IBAction func clearResult(_ sender: UIButton) {
        resultLabel.text = "0"
        isTyping = false
    }
    @IBAction func numberIsClicked(_ sender: UIButton) {
        if let num = sender.titleLabel?.text {
            if isTyping {
                resultLabel.text! += num
            } else {
                resultLabel.text = num
                isTyping = true
            }
        }
    }
    
    
}


