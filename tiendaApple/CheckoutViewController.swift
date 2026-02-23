//
//  CheckoutViewController.swift
//  tiendaApple
//
//  Created by Administrador on 28/5/25.
//

import UIKit

class CheckoutViewController: UIViewController {
    
    
    @IBOutlet weak var UserName: UITextField!
    @IBOutlet weak var UserLastname: UITextField!
    @IBOutlet weak var UserAddress: UITextField!
    @IBOutlet weak var UserHouseNumber: UITextField!
    @IBOutlet weak var UserCode: UITextField!
    @IBOutlet weak var UserCountry: UITextField!
    @IBOutlet weak var UserCity: UITextField!
    @IBOutlet weak var finalAmountLabel: UILabel!
    
    
    
    var discountCode: String?
    var totalWithoutDiscount: Double!

    override func viewDidLoad() {
        super.viewDidLoad()

        finalAmountLabel.text = String(format: "TOTAL: %.2f€", totalWithoutDiscount)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "payIdentifier" {
            
            if let destinationVC = segue.destination as? PayViewController {
                
                destinationVC.payUserName = UserName.text! + " " + UserLastname.text!
                destinationVC.payUserAddress = UserAddress.text! + " " + UserHouseNumber.text! + ",   " + UserCode.text!
                destinationVC.payCityCountry = UserCity.text! + ", " + UserCountry.text!
                destinationVC.totalPrice = "TOTAL: " + String(format: "%.2f", totalWithoutDiscount) + "€"
            }
            
        }
        
    }

}
