//
//  NewPrescriptionTableViewCell.swift
//  Meetdoc
//
//  Created by HTS-PRO on 07/03/24.
//  Copyright © 2024 BTMani. All rights reserved.
//

import UIKit

class NewPrescriptionTableViewCell: UITableViewCell {
    @IBOutlet weak var fullView: UIView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
    @IBOutlet weak var doctorNameLbl: UILabel!
    @IBOutlet weak var timeLbl: UILabel!
    @IBOutlet weak var prescriptionLbl: UILabel!
    @IBOutlet weak var moreButton: UIButton!
    @IBOutlet weak var imageBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configUI(){
        self.fullView.layer.borderWidth = 0.5
        self.fullView.layer.borderColor = (UIColor(named: "BorderColor") ?? .white).cgColor
        self.fullView.viewRadius(radius: 5)
        self.nameLbl.config(color: UIColor(named: "AppColor"), font: fontSemi14, align: .left, text: "")
        self.dateLbl.config(color: UIColor(named: "appblackcolor"), font: fontRegular12, align: .right, text: "")
        self.doctorNameLbl.config(color: UIColor(named: "appblackcolor"), font: fontRegular12, align: .left, text: "")
        self.timeLbl.config(color: UIColor(named: "appblackcolor"), font: fontRegular12, align: .right, text: "")
        self.prescriptionLbl.config(color: UIColor(named: "appblackcolor"), font: smallFont, align: .center, text: "digital_prescription")
        self.dateLbl.text = "Date: 07/08/2023"
        self.timeLbl.text = "Time: 6:30 p.m"
        self.doctorNameLbl.text = "Doctor: Siva"
    }
    
    func loadData(_ prescriptionData: PrescriptionResultModel) {
        self.prescriptionLbl.config(color: UIColor(named: "appblackcolor"), font: smallFont, align: .center, text: "digital_prescription")
        self.dateLbl.text = "Date: \((Utility.shared.convertTimeStampWithDateFormat(timeStamp: "\(prescriptionData.date ?? "")", dateFormat: "dd/MM/yyyy")))"
        self.timeLbl.text = "Time: \((Utility.shared.convertTimeStampWithDateFormat(timeStamp: "\(prescriptionData.time ?? "")", dateFormat: "h:mm a")))"
        self.doctorNameLbl.text = "Doctor: \(prescriptionData.doctor_name ?? "")"
    }
    
    @IBAction func prescriptionViewBtn(_ sender: Any) {
    }
    
    @IBAction func moreBtnTapped(_ sender: Any) {
    }
}
