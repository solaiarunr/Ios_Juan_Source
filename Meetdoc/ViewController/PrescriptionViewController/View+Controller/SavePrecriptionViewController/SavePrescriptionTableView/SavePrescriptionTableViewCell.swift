//
//  SavePrescriptionTableViewCell.swift
//  Meetdoc
//
//  Created by HTS-PRO on 25/03/24.
//  Copyright © 2024 BTMani. All rights reserved.
//

import UIKit

class SavePrescriptionTableViewCell: UITableViewCell {

    @IBOutlet var editBtn: UIButton!
    @IBOutlet var deleteBtn: UIButton!
    @IBOutlet var medicineLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.editBtn.isHidden = true
        self.medicineLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "")
        // Initialization code
    }
    
}
