//
//  CartTableViewController.swift
//  tiendaApple
//
//  Created by Administrador on 27/5/25.
//

import UIKit

class CartTableViewController: UITableViewController {
    
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var discountCodeField: UITextField!
    @IBAction func discountCodeChanged(_ sender: UITextField) {
        updateTotal()
    }
    
    var total: Double = 0.0

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        
        tableView.reloadData()
        updateTotal()
    }
    
    

    override func numberOfSections(in tableView: UITableView) -> Int {
        
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return CartManager.shared.items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cartCell", for: indexPath) as! CartTableViewCell

        let device = CartManager.shared.items[indexPath.row]
        cell.NameCart.text = device.nameDevices
        cell.PriceCart.text = device.priceDevices
        cell.ImageCart.image = device.imageDevices

        
        cell.deleteAction = { [weak self, weak cell] in
            guard let self = self, let cell = cell else { return }
            
            if let indexPath = self.tableView.indexPath(for: cell) {
                let deviceToDelete = CartManager.shared.items[indexPath.row]

                let alert = UIAlertController(title: "Eliminar producto",message: "¿Quieres eliminar \(deviceToDelete.nameDevices)?",preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel, handler: nil))
                alert.addAction(UIAlertAction(title: "Eliminar", style: .destructive, handler: { _ in
                    CartManager.shared.items.remove(at: indexPath.row)
                    self.tableView.deleteRows(at: [indexPath], with: .automatic)
                    self.updateTotal()
                }))

                self.present(alert, animated: true)
            }
        }

        return cell
    }

    func updateTotal() {
        total = 0.0

        for item in CartManager.shared.items {
            let priceString = item.priceDevices


            let regex = try! NSRegularExpression(pattern: #"[\d.,]+\s*€"#, options: [])
            let matches = regex.matches(in: priceString, range: NSRange(priceString.startIndex..., in: priceString))

            var foundPrices: [Double] = []

            for match in matches {
                if let range = Range(match.range, in: priceString) {
                    var rawPrice = String(priceString[range])
                    rawPrice = rawPrice
                        .replacingOccurrences(of: "€", with: "")
                        .replacingOccurrences(of: ".", with: "")
                        .replacingOccurrences(of: ",", with: ".")
                        .replacingOccurrences(of: " ", with: "")
                        .replacingOccurrences(of: " ", with: "")


                    if let price = Double(rawPrice) {
                        foundPrices.append(price)
                    }
                }
            }

   
            if let finalPrice = foundPrices.max() {
                total += finalPrice
            }
        }

        
        if discountCodeField.text?.trimmingCharacters(in: .whitespacesAndNewlines).uppercased() == "ADRIAN10" {
            total *= 0.9
        }

        totalLabel.text = String(format: "Total: %.2f€", total)
    }


    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "CheckoutIdentifier" {
            if let destinationVC = segue.destination as? CheckoutViewController{
                
                destinationVC.discountCode = discountCodeField.text
                destinationVC.totalWithoutDiscount = total
            }
            
            
        }
        
    }



    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
}

