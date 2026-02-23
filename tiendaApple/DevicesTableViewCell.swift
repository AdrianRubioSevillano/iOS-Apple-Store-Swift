//
//  DevicesTableViewCell.swift
//  tiendaApple
//
//  Created by Administrador on 26/5/25.
//

import UIKit

class DevicesTableViewCell: UITableViewCell {
    
    @IBOutlet weak var DeviceImage2: UIImageView!
    @IBOutlet weak var DeviceName2: UILabel!
    @IBOutlet weak var DevicePrice: UILabel!
    override func awakeFromNib() {
        
        
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
