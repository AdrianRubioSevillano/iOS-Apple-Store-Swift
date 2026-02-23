//
//  PayViewController.swift
//  tiendaApple
//
//  Created by Administrador on 28/5/25.
//

import UIKit

class PayViewController: UIViewController {
    
    
    @IBOutlet weak var PayUserName: UILabel!
    @IBOutlet weak var PayUserAddress: UILabel!
    @IBOutlet weak var PayCityCountry: UILabel!
    @IBOutlet weak var TotalPrice: UILabel!
    @IBOutlet weak var NumberCreditCart: UITextField!
    @IBOutlet weak var ExpirationDate: UITextField!
    @IBOutlet weak var SecurityCode: UITextField!
    @IBAction func PayButton(_ sender: UIButton) {
        let confirmAlert = UIAlertController(title: "Pago completado", message: "Gracias por su compra", preferredStyle: .alert)
        
        
        let alertAction = UIAlertAction(title: "Aceptar", style: .default) { (_) in
            self.clearTextFields()
            self.tabBarController?.selectedIndex = 0
        }
        
        confirmAlert.addAction(alertAction)
        present(confirmAlert, animated: true)
        
        
    }

  
        
          
    var payUserName: String?
    var payUserAddress: String?
    var payCityCountry: String?
    var totalPrice: String?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        self.PayUserName.text = payUserName
        self.PayUserAddress.text = payUserAddress
        self.PayCityCountry.text = payCityCountry
        self.TotalPrice.text = totalPrice
    }
    
    func clearTextFields() {
        
        NumberCreditCart.text = ""
        ExpirationDate.text = ""
        SecurityCode.text = ""
    }

  
}
