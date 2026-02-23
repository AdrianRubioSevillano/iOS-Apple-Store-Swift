//
//  CartTableViewCell.swift
//  tiendaApple
//
//  Created by Administrador on 27/5/25.
//

import UIKit

class CartTableViewCell: UITableViewCell {
    
   
    @IBOutlet weak var ImageCart: UIImageView!
    @IBOutlet weak var NameCart: UILabel!
    @IBOutlet weak var PriceCart: UILabel!
    
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        deleteAction?()
    }
    
    var deleteAction: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
