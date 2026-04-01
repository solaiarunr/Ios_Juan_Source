//
//  EmojiTableViewCell.swift
//  Meetdoc
//
//  Created by Hitasoft on 28/01/21.
//  Copyright © 2021 BTMani. All rights reserved.
//

import UIKit

class EmojiTableViewCell: UITableViewCell {

    @IBOutlet weak var gifImageView: UIImageView!
    @IBOutlet weak var bgViewBottomConst: NSLayoutConstraint!
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var profileView: UIView!
    @IBOutlet weak var wholeStackView: UIStackView!
    @IBOutlet weak var chatStackView: UIStackView!
    @IBOutlet weak var profileImageView: UIImageView!
    var chatUserId = ""
    var refreshChat: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }
    func configUI() {
        self.profileImageView.contentMode = .scaleAspectFill
        self.profileImageView.cornerViewRadius()
    }
    override func layoutIfNeeded() {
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
        let userID = "\(UserDefaultModule().getCurrentUserID() as? String ?? "")"
        self.gifImageView.contentMode = .scaleAspectFit
        self.gifImageView.sd_setImage(with: URL(string: chatData.message ?? "")) { (image, error, cache, url) in
            
        }
//        self.gifImageView.sd_setImage(with: URL(string: chatData.message ?? ""), placeholderImage: #imageLiteral(resourceName: "doctorProfile"))
        if userID == "\(chatData.userId ?? 0)" {
            self.chatStackView.removeArrangedSubview(profileView)
            self.chatStackView.insertArrangedSubview(profileView, at: 1)
            self.wholeStackView.alignment = .trailing
            self.bgView.backgroundColor = UIColor(named: "HeaderColor")
        }
        else {
            self.chatStackView.removeArrangedSubview(profileView)
            self.chatStackView.insertArrangedSubview(profileView, at: 0)
            self.wholeStackView.alignment = .leading
            self.bgView.backgroundColor = UIColor(named: "ChatBGColor")
        }
        self.layoutIfNeeded()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
