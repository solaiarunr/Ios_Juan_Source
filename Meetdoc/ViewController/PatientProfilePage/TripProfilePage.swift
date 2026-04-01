//
//  TripProfilePage.swift
//  Meetdoc
//
//  Created by BTMani on 21/03/18.
//  Copyright © 2018 BTMani. All rights reserved.
//

import UIKit
import SDWebImage
import GoogleMobileAds

class TripProfilePage: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    @IBOutlet weak var bannerWholeView: UIView!
    @IBOutlet weak var bannerView: GADBannerView!
    @IBOutlet weak var uesrImageview: UIImageView!
    @IBOutlet weak var descLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var profilePageTableView: UITableView!
    var profileListArray = NSMutableArray()
    var profileImageArray = NSMutableArray()
    var loginData = [UserLoginResultModel]()
    var getUserName = String()
    var getLastName = String()
    var getUserImage = UIImage()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.checkReachability()
        self.loginData = [UserDefaultModule.shared.getLoginData()]
        profileListArray =
            ["","view_edit_profile","notifications","setting","reviews","invite_friends","help", "delete", "logout"]
        profilePageTableView.register(UINib(nibName: "ProfileFirstCell", bundle: nil), forCellReuseIdentifier: "ProfileFirstCell")
        profilePageTableView.register(UINib(nibName: "ProfileCell", bundle: nil), forCellReuseIdentifier: "ProfileCell")
        profileImageArray = ["","profile","notification_icon","settings_icon","Review","invite_icon","help_icon","Delete_icon", "Logout"]
        
        self.userNameLabel.config(color: UIColor(named: "TitleColor") ?? .white, font: semiBold22, align: .left, text: "firstname")
        
        SDImageCache.shared.removeImage(forKey: loginData.first?.userImage ?? "", withCompletion: nil)
        self.uesrImageview.sd_setImage(with: URL(string: loginData.first?.userImage ?? ""), placeholderImage:#imageLiteral(resourceName: "placeholder"))
        self.profilePageTableView.showsVerticalScrollIndicator = false
        self.configUI()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        self.parent?.navigationItem.leftBarButtonItems = nil
        self.parent?.navigationItem.rightBarButtonItems = nil
        self.profilePageTableView.reloadData()
        configUI()
    }
    func configUI() {
        self.bannerWholeView.isHidden = true
        if loginData.first != nil {
            let fristNameStr : String = loginData.first?.firstName ?? ""
            let lastName : String = loginData.first?.lastName ?? ""
            self.userNameLabel.text = "\(fristNameStr) \(lastName)"
            self.uesrImageview.sd_setImage(with: URL(string: loginData.first?.userImage ?? ""), placeholderImage:#imageLiteral(resourceName: "placeholder"))
            self.uesrImageview.layer.masksToBounds = true
        }
        if self.view.tag == 0 {
            profileListArray =
                ["","view_edit_profile","notifications","setting","reviews","invite_friends","help","delete","logout"]
        }
        else {
            profileListArray =
                ["","view_edit_profile","notifications","setting","payment","reviews","invite_friends","help","delete","logout"]
        }
//        self.loadAddOns()
        self.loadData()
    }
    func loadData() {
        ProfileViewModel().loadProfileData(userid: (UserDefaultModule.shared.getLoginData().userId ?? ""), onSuccess: { (success) in
            if success {
                self.profilePageTableView.reloadData()
            }
        }) { (failure) in
        }
    }
    override func viewDidAppear(_ animated: Bool) {
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return UIStatusBarStyle.lightContent
    }
    @IBAction func viewButtonAct(_ sender: UIButton) {
        let pageNaviObj = ProfilePage()
        self.navigationController?.pushViewController(pageNaviObj, animated: true)
    }
    // MARK: - UITableViewDataSource
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return profileListArray.count
    }
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat{
        if indexPath.row == 0 {
            return UITableView.automaticDimension
        }
        let is_iPhoneX = UIScreen.main.bounds.size.height == 812.0
        if (is_iPhoneX){
            return 75
        }else{
            return 65
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileFirstCell") as! ProfileFirstCell
            cell.usernameLabel.text = "\(UserDefaultModule.shared.getLoginData().firstName ?? "") \(UserDefaultModule.shared.getLoginData().lastName ?? "")"
            
            cell.userImageView.sd_setImage(with: URL(string: UserDefaultModule.shared.getLoginData().userImage ?? ""), placeholderImage: #imageLiteral(resourceName: "doctorProfile"))
            cell.userImageView.setBorder(color: UIColor(named: "AppColor") ?? .white)
            cell.selectionStyle = .none
            return cell
        }
        else {
            let profileTableCell = tableView.dequeueReusableCell(withIdentifier:
                                                                    "ProfileCell", for: indexPath) as! ProfileCell
            profileTableCell.configureCellWithDetails(list_name: profileListArray[indexPath.row] as! String)
            if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
                profileTableCell.nextIcon.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
            }
            profileTableCell.selectionStyle = .none
            let yourImage: UIImage = UIImage(named: profileImageArray.object(at: indexPath.row) as! String)!
            profileTableCell.listIcon?.image = yourImage
            if (indexPath.row >= (profileListArray.count - 2)) {
                profileTableCell.lineView.isHidden = (indexPath.row == (profileListArray.count - 1))
                profileTableCell.nextIcon.isHidden = true
            }
            else {
                profileTableCell.nextIcon.isHidden = false
                profileTableCell.lineView.isHidden = false
            }
            return profileTableCell
        }
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath)
    {
        if indexPath.row == 1 {
            let pageNaviObj = ProfilePage()
            pageNaviObj.delegate = self
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }
        if indexPath.row == 2
        {
            let pageNaviObj = NotificationPage()
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }
        else if indexPath.row == 3
        {
            let pageNaviObj = SettingsPage()
            pageNaviObj.titleLbltext = profileListArray[indexPath.row] as? String
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }
        //review
        else if indexPath.row == 4{
            let pageNaviObj = ReviewPage()
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }
        else if indexPath.row == 5{
            let pageNaviObj = InviteFriends()
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }//help
        else if indexPath.row == 6
        {
            let pageNaviObj = HelpViewController()
            self.navigationController?.pushViewController(pageNaviObj, animated: true)
        }
        else if indexPath.row == 7 {
            let actionSheet = UIAlertController(title: nil, message: Utility().language().value(forKey: "Are you sure you want to delete this account") as? String ?? "Are you sure you want to delete this account", preferredStyle: .alert)
            actionSheet.setTitlet(font: fontRegular, color: .black)
            let logOut = UIAlertAction(title: (Utility().language().value(forKey: "OK") as? String ?? "OK").capitalized, style: .default, handler: { (action) -> Void in
                UserDefaultModule().deleteAccount(self)
            })
            let cancel = UIAlertAction(title: (Utility().language().value(forKey: "cancel") as? String ?? "cancel").capitalized, style: .default, handler: { (action) -> Void in
            })
            actionSheet.addAction(logOut)
            actionSheet.addAction(cancel)
            self.present(actionSheet, animated: true, completion: nil)
        }
        else if indexPath.row == 8
        {
            let actionSheet = UIAlertController(title: nil, message: Utility().language().value(forKey: "logout_title") as? String ?? "logout_title", preferredStyle: .alert)
            actionSheet.setTitlet(font: fontRegular, color: .black)
            let logOut = UIAlertAction(title: (Utility().language().value(forKey: "OK") as? String ?? "OK").capitalized, style: .default, handler: { (action) -> Void in
                UserDefaultModule().userLogout()
            })
            let cancel = UIAlertAction(title: (Utility().language().value(forKey: "cancel") as? String ?? "cancel").capitalized, style: .cancel, handler: { (action) -> Void in
            })
            actionSheet.addAction(logOut)
            actionSheet.addAction(cancel)
            self.present(actionSheet, animated: true, completion: nil)
        }
    }
}
extension TripProfilePage: userData{
    func addUserName(name: String, lastName: String, userImage: UIImage) {
        self.getUserName =  "\(name) \(lastName)"
        self.getUserImage = userImage
    }
    
}

/*
extension TripProfilePage: GADBannerViewDelegate {
    func loadAddOns() {
        bannerWholeView.isHidden = true
        if IS_GOOGLE_ADSENSE {
            bannerWholeView.isHidden = false
            bannerView.adUnitID = BANNNER_ID
            bannerView.rootViewController = self
            bannerView.load(GADRequest())
        }
    }
    /// Tells the delegate an ad request loaded an ad.
    func adViewDidReceiveAd(_ bannerView: GADBannerView) {
        print("adViewDidReceiveAd")
        bannerWholeView.isHidden = false
        bannerView.alpha = 0
        UIView.animate(withDuration: 1, animations: {
            bannerView.alpha = 1
        })
    }
    
    /// Tells the delegate an ad request failed.
    func adView(_ bannerView: GADBannerView,
                didFailToReceiveAdWithError error: GADRequestError) {
        print("adView:didFailToReceiveAdWithError: \(error.localizedDescription)")
    }
    
    /// Tells the delegate that a full-screen view will be presented in response
    /// to the user clicking on an ad.
    func adViewWillPresentScreen(_ bannerView: GADBannerView) {
        print("adViewWillPresentScreen")
    }
    
    /// Tells the delegate that the full-screen view will be dismissed.
    func adViewWillDismissScreen(_ bannerView: GADBannerView) {
        print("adViewWillDismissScreen")
    }
    
    /// Tells the delegate that the full-screen view has been dismissed.
    func adViewDidDismissScreen(_ bannerView: GADBannerView) {
        print("adViewDidDismissScreen")
    }
    
    /// Tells the delegate that a user click will open another app (such as
    /// the App Store), backgrounding the current app.
    func adViewWillLeaveApplication(_ bannerView: GADBannerView) {
        print("adViewWillLeaveApplication")
    }
}
*/
