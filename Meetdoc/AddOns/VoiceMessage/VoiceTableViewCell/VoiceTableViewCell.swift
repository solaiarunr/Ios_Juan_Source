//
//  VoiceTableViewCell.swift
//  Meetdoc
//
//  Created by Hitasoft on 27/01/21.
//  Copyright © 2021 BTMani. All rights reserved.
//

import UIKit
import NVActivityIndicatorView

class VoiceTableViewCell: UITableViewCell {

    @IBOutlet weak var loaderView: NVActivityIndicatorView!
    @IBOutlet weak var progressSlider: UISlider!
    @IBOutlet weak var playButton: UIButton!
    @IBOutlet weak var bgViewBottomConst: NSLayoutConstraint!
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var profileView: UIView!
    @IBOutlet weak var wholeStackView: UIStackView!
    @IBOutlet weak var chatStackView: UIStackView!
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    var chatUserId = ""
    var refreshChat: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }
    func configUI() {
        self.loaderView.isHidden = true
//        self.progressSlider.setThumbImage(#imageLiteral(resourceName: "dry-clean"), for: .normal)
        self.profileImageView.contentMode = .scaleAspectFill
        self.profileImageView.cornerViewRadius()
        self.titleLabel.config(color: UIColor(named: "White") ?? .white, font: fontRegular13, align: .right, text: "")
    }
    override func layoutIfNeeded() {
//        self.bgView.layer.cornerRadius = 10
//        self.bgView.clipsToBounds = true
        let userID = "\(UserDefaultModule().getCurrentUserID() as? String ?? "")"
        if userID == chatUserId && UserDefaultModule.shared.getAppLanguage().capitalized != "Arabic" {
            self.bgView.clipsToBounds = true
            self.bgView.layer.cornerRadius = 10
            self.bgView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMaxYCorner, .layerMinXMinYCorner]
        }
        else {
            self.bgView.clipsToBounds = true
            self.bgView.layer.cornerRadius = 10
            self.bgView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMaxXMaxYCorner, .layerMinXMinYCorner]
        }
    }
    func loadData(_ chatData: ChatResultModel) {
        self.chatUserId = "\(chatData.userId ?? 0)"
        self.profileImageView.sd_setImage(with: URL(string: chatData.userImage), placeholderImage:#imageLiteral(resourceName: "doctorProfile"))
        self.titleLabel.text = chatData.audioDuration
//        self.titleLabel.sizeToFit()
        let timeArray = (chatData.audioDuration ?? "").components(separatedBy: ":")
        if timeArray.count >= 2 {
            let min = (Int(timeArray.first ?? "") ?? 0)*60
            let sec = (Int(timeArray.last ?? "") ?? 0)
            let total=min+sec
            self.progressSlider.minimumValue = 0
            self.progressSlider.maximumValue = Float(total)
        }

        let userID = "\(UserDefaultModule().getCurrentUserID() as? String ?? "")"
        if userID == "\(chatData.userId ?? 0)" {
            self.playButton.tintColor = UIColor(named: "White")
            self.loaderView.color = UIColor(named: "White") ?? .white
            progressSlider.setThumbImage(UIImage(named:"dry-clean"), for: .normal)
            progressSlider.setThumbImage(UIImage(named:"dry-clean"), for: .highlighted)
            self.progressSlider.minimumTrackTintColor = UIColor(named: "White")
            self.progressSlider.maximumTrackTintColor = UIColor(named: "transparentColor")
            self.titleLabel.textColor = UIColor(named: "White") ?? .white
            self.chatStackView.removeArrangedSubview(profileView)
            self.chatStackView.insertArrangedSubview(profileView, at: 1)
            self.wholeStackView.alignment = .trailing
            self.bgView.backgroundColor = UIColor(named: "HeaderColor")
        }
        else {
            self.loaderView.color = UIColor(named: "AppColor") ?? .white
            self.playButton.tintColor = UIColor(named: "AppColor")
            progressSlider.setThumbImage(UIImage(named:"dry-clean-2"), for: .normal)
            progressSlider.setThumbImage(UIImage(named:"dry-clean-2"), for: .highlighted)
            self.progressSlider.minimumTrackTintColor = UIColor(named: "AppColor")
            self.progressSlider.maximumTrackTintColor = UIColor(named: "transparentColor")
            self.titleLabel.textColor = UIColor(named: "TitleColor") ?? .white
            self.chatStackView.removeArrangedSubview(profileView)
            self.chatStackView.insertArrangedSubview(profileView, at: 0)
            self.wholeStackView.alignment = .leading
            self.bgView.backgroundColor = UIColor(named: "ChatBGColor")
        }
        self.layoutIfNeeded()
    }
    override func prepareForReuse() {
        super.prepareForReuse()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
