//
//  ShopTableViewCell.swift
//  tiendaApple
//
//  Created by Administrador on 26/5/25.
//

import UIKit

class ShopTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var DeviceName: UILabel!
    @IBOutlet weak var DeviceDescription: UILabel!
    @IBOutlet weak var DeviceImage: UIImageView!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
