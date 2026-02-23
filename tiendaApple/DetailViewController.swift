//
//  DetailViewController.swift
//  tiendaApple
//
//  Created by Administrador on 27/5/25.
//

import UIKit

class DetailViewController: UIViewController {
    
    
    @IBOutlet weak var DetailName: UILabel!
    @IBOutlet weak var DetailPrice: UILabel!
    @IBOutlet weak var DetailImage: UIImageView!
    @IBOutlet weak var DetailDescription: UITextView!
    
    
    
    var detailName: String?
    var detailPrice: String?
    var detailImage: UIImage?
    var detailText: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

            self.DetailName.text = detailName
            self.DetailPrice.text = detailPrice
            self.DetailImage.image = detailImage
            self.DetailDescription.text = detailText
        
    }
    
    @IBAction func DetailButton(_ sender: UIButton) {
        
        guard let name = detailName,
                  let price = detailPrice,
                  let image = detailImage,
                  let description = detailText
        else {
                return
            }
            
            let device = Devices(nameDevices: name, priceDevices: price, imageDevices: image, descriptionDevices: description)
            CartManager.shared.add(device)
        
            
            let alert = UIAlertController(title: "Añadido a la cesta", message: "\(name) se ha añadido correctamente.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        
            
        }
    
    
    
}

