//
//  InfoViewController.swift
//  CalculatorApp
//
//  Created by Christina Campbell on 12/8/23.
//

import Foundation
import UIKit


class InfoViewController : UIViewController {
    
    @IBOutlet weak var header: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        header.text = "Information"
    }
}
