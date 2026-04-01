//
//  ChatTranslationViewController.swift
//  Meetdoc
//
//  Created by Hitasoft on 25/01/21.
//  Copyright © 2021 BTMani. All rights reserved.
//

import UIKit

class ChatTranslationViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    var translateArray = [Language]()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
        self.configUI()
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)

    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: self)
    }
    func configUI() {
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: getLanguage["change_chat_language"] ?? "change_chat_language", fColor: "White", fontName: regularFont, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        self.tableView.register(UINib(nibName: "ChatTranslationTableViewCell", bundle: nil), forCellReuseIdentifier: "ChatTranslationTableViewCell")
        SwiftGoogleTranslate.shared.start(with: GOOGLE_API_KEY)
        self.getSupportedLanguages()
    }
    func getSupportedLanguages(){
        Utility.shared.startAnimation(viewController: self)
        SwiftGoogleTranslate.shared.languages { (languages, error) in
            if let languages = languages {
                DispatchQueue.main.async {
                    self.translateArray = languages
                    print("call tranlate \(languages)")
                    self.tableView.reloadData()
                }
            }else{
                print("error tranlate \(String(describing: error?.localizedDescription))")
            }
            DispatchQueue.main.async {
                Utility.shared.stopAnimation(viewController: self)
            }
        }
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            if isLeft == 0 {
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}
extension ChatTranslationViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 1
        }
        return translateArray.count
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if translateArray.count > 0 {
            return 2
        }
        return 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ChatTranslationTableViewCell") as! ChatTranslationTableViewCell
        cell.checkImageView.image = #imageLiteral(resourceName: "Check_UnSel")
        cell.selectionStyle = .none
        if indexPath.section == 0 {
            cell.titleLabel.text = getLanguage["none"] ?? "none"
            if SwiftGoogleTranslate.shared.selectdLanguage.name == "none"
            {
                cell.checkImageView.image = #imageLiteral(resourceName: "Check_Sel")
            }
        }
        else {
            cell.loadData(self.translateArray[indexPath.row])
            if SwiftGoogleTranslate.shared.selectdLanguage.language.lowercased() == self.translateArray[indexPath.row].language.lowercased() {
                cell.checkImageView.image = #imageLiteral(resourceName: "Check_Sel")
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.section == 0 {
            SwiftGoogleTranslate.shared.selectdLanguage = Language(language: "none", name: "none")
        }
        else {
            SwiftGoogleTranslate.shared.selectdLanguage = self.translateArray[indexPath.row]
        }
        UserDefaultModule.shared.setChatLanguage(language: SwiftGoogleTranslate.shared.selectdLanguage)
        self.tableView.reloadData()
        DispatchQueue.main.async {
            self.navigationController?.popViewController(animated: true)
        }
    }
}
