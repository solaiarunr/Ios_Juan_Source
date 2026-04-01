//
//  HostListTableViewCell.swift
//  AirFinch_Swift
//
//  Created by Hitasoft on 04/02/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
//import FacebookCore

class BookingHistoryTableViewCell: UITableViewCell {
    
    @IBOutlet weak var bookingTimeLabel: UILabel!
    @IBOutlet weak var videoButton: UIButton!
    @IBOutlet weak var acceptButton: UIButton!
    @IBOutlet weak var declineButton: UIButton!
    @IBOutlet weak var shadowView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var doctorImageView: UIImageView!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var specialityLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var actionStackView: UIStackView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }
    func configUI() {
        self.shadowView.elevationEffect()
        self.titleLabel.config(color: UIColor(named: "TitleColor"), font: headerFont, align: .left, text: "")
        self.addressLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.dateLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.bookingTimeLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .right, text: "")
        self.specialityLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.statusLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.acceptButton.config(color: UIColor(named: "White"), font: regular14, align: .center, title: "accept")
        self.declineButton.config(color: UIColor(named: "White"), font: regular14, align: .center, title: "decline")
      
        self.videoButton.cornerRoundRadius()
        
        self.shadowView.cornerViewMiniumRadius()
        self.acceptButton.cornerViewMiniumRadius()
        self.declineButton.cornerViewMiniumRadius()
        self.doctorImageView.contentMode = .scaleAspectFill
        self.doctorImageView.image = UIImage(named: "doctorProfile")
        self.doctorImageView.cornerViewRadius()
        self.acceptButton.backgroundColor = UIColor(named: "AppColor")
        self.declineButton.backgroundColor = UIColor(named: "AppColor")
        self.bookingTimeLabel.isHidden = true
    }
    func loadData(_ result: BookingHistoryResultModel) {
        if (UserDefaultModule.shared.getLoginData().type ?? "") != "doctor" {
            self.titleLabel.text = "Dr.\(result.userName ?? "")"
        }
        else {
            self.titleLabel.text = result.userName
        }
        self.specialityLabel.isHidden = true
        self.addressLabel.text = result.location
//        self.addressLabel.sizeToFit()
//        self.addressLabel.numberOfLines = 0
        self.doctorImageView.sd_setImage(with: URL(string: result.userImage), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)

        self.specialityLabel.text = result.speciality
        self.statusLabel.text = getLanguage[result.status.lowercased()] ?? result.status
//        let bookingDate = Utility.shared.convertTimeStampWithDateFormat(timeStamp: "\((result.bookingDate ?? 0))", dateFormat: "dd-MM-YYYY")
//        self.dateLabel.text = "\(bookingDate) \(result.time ?? "")"
        if (UserDefaultModule.shared.getLoginData().type ?? "") == "doctor" {
//            let bookingDate = Utility.shared.convertTimeStampWithDateFormat(timeStamp: "\((result.bookingDate ?? 0))", dateFormat: "dd-MM-YYYY")
            let bookingDate = Utility.shared.utctoLocalDateTime(timeStamp: "\((result.utcappstart ?? ""))", type: "date", format: "dd-MM-YYYY")
            self.dateLabel.text = "\(bookingDate) \(result.time ?? "")"
        } else {
//            let bookingDate = Utility.shared.utctoLocalDate(timeStamp: "\((result.bookingDate ?? 0))")
//            let bookingTime = Utility.shared.utctoLocalTime(timeStamp: "\((result.bookingDate ?? 0))")
            let bookingDate = Utility.shared.utctoLocalDateTime(timeStamp: "\((result.utcappstart ?? ""))", type: "date", format: "dd-MM-YYYY")
            let bookingTime = Utility.shared.utctoLocalDateTime(timeStamp: "\((result.utcappstart ?? ""))", type: "time", format: "HH:mm")
            self.dateLabel.text = "\(bookingDate) \(bookingTime)"
        }
//        let bookingDate = Utility.shared.utctoLocalDate(timeStamp: "\((result.bookingDate ?? 0))")
//        let bookingTime = Utility.shared.utctoLocalTime(timeStamp: "\((result.bookingDate ?? 0))")
//        self.dateLabel.text = "\(bookingDate) \(bookingTime)"
        self.videoButton.isHidden = true
        if UserDefaultModule.shared.getLoginData().type != "doctor" {
            self.videoButton.isHidden = result.slotBookingtype == "videovisit" ? false : true
        }
        self.layoutSubviews()
//        self.bookingTimeLabel.text = result.time
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    override func layoutSubviews() {
        self.shadowView.elevationEffect()
        super.layoutSubviews()
        //        self.shadowView.darkElevationEffect()
    }
}
