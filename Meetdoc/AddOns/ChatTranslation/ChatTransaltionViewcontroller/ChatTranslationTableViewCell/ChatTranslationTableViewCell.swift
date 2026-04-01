//
//  ChatTranslationTableViewCell.swift
//  Meetdoc
//
//  Created by Hitasoft on 25/01/21.
//  Copyright © 2021 BTMani. All rights reserved.
//

import UIKit

class ChatTranslationTableViewCell: UITableViewCell {

    @IBOutlet weak var checkImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }
    func configUI() {
        self.titleLabel.config(color: UIColor(named: "TitleColor"), font: regularFont, align: .left, text: "")
    }
    func loadData(_ language: Language) {
        self.titleLabel.text = language.name
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
