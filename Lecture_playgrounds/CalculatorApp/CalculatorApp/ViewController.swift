//
//  ViewController.swift
//  CalculatorApp
//
//  Created by Christina Campbell on 12/1/23.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }
     
    override func viewDidAppear(_ animated: Bool) {
        
    }

    @IBAction func twoIsClicked(_ sender: UIButton) {
        print("2 is clicked")
        resultLabel.text = "2"
    }
    
    @IBAction func oneIsClicked(_ sender: UIButton) {
        print("1 is clicked")
        resultLabel.text = "1"
    }
    
}


