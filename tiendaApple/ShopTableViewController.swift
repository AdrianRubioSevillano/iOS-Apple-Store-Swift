//
//  ShopTableViewController.swift
//  tiendaApple
//
//  Created by Administrador on 26/5/25.
//

import UIKit

class ShopTableViewController: UITableViewController {
    
    var devices = [Shop]()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let device1 = Shop(deviceName: "iPhone", deviceDescription: "Explora todos los iPhones", deviceImage: UIImage(named: "iphones")!)
        let device2 = Shop(deviceName: "Mac", deviceDescription: "Explora todos los Macs", deviceImage: UIImage(named: "macs")!)
        let device3 = Shop(deviceName: "iPad", deviceDescription: "Explora todos los iPads", deviceImage: UIImage(named: "ipads")!)
        let device4 = Shop(deviceName: "Apple Watch", deviceDescription: "Explora todos los Apple Watchs", deviceImage: UIImage(named: "applewatch")!)
        let device5 = Shop(deviceName: "AirPods", deviceDescription: "Explora todos los AirPods", deviceImage: UIImage(named: "airpods")!)
        
        devices = [device1, device2, device3, device4, device5]

    }

    override func numberOfSections(in tableView: UITableView) -> Int {

        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
  
        return devices.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "shopIdentifier", for: indexPath) as! ShopTableViewCell
        
        cell.DeviceName.text = devices[indexPath.row].deviceName
        cell.DeviceDescription.text = devices[indexPath.row].deviceDescription
        cell.DeviceImage.image = devices[indexPath.row].deviceImage
        
        return cell
    }


    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDevicesIdentifier" {
            if let destino = segue.destination as? DevicesTableViewController,
               let indexPath = tableView.indexPathForSelectedRow {
                let category = devices[indexPath.row].deviceName
                destino.category = category
            }
        }
    }

    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 320
    }
    
    
    

}
