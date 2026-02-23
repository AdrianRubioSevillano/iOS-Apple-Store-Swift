//
//  Devices.swift
//  tiendaApple
//
//  Created by Administrador on 26/5/25.
//

import Foundation
import UIKit

class Devices{
    
    var nameDevices:String
    var priceDevices:String
    var imageDevices:UIImage
    var descriptionDevices:String
    
    init(nameDevices: String, priceDevices: String, imageDevices: UIImage, descriptionDevices: String) {
        self.nameDevices = nameDevices
        self.priceDevices = priceDevices
        self.imageDevices = imageDevices
        self.descriptionDevices = descriptionDevices
        
    }

    
}
