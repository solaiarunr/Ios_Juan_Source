//
//  BookingDetailsViewController.swift
//  AirFinch_Swift
//
//  Created by Hitasoft on 28/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
import Cosmos
import ZegoUIKit
import Toast_Swift
import ZegoUIKitPrebuiltCall
import ZegoUIKitSignalingPlugin

class BookingDetailsViewController: UIViewController {
    
    @IBOutlet weak var prescriptionButton: UIButton!
    @IBOutlet weak var chatButton: UIButton!
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var totalTitleLabel: UILabel!
    @IBOutlet weak var siteLabel: UILabel!
    @IBOutlet weak var siteTitleLabel: UILabel!
    @IBOutlet weak var taxLabel: UILabel!
    @IBOutlet weak var taxTitleLabel: UILabel!
    @IBOutlet weak var wholeStackView: UIStackView!
    @IBOutlet weak var statusStackView: UIStackView!
    @IBOutlet weak var videoVisitButton: UIButton!
    @IBOutlet weak var payButton: UIButton!
    @IBOutlet weak var ratingCountLabel: UILabel!
    @IBOutlet weak var ratingView: CosmosView!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var specialityLabel: UILabel!
    @IBOutlet weak var doctorNameLabel: UILabel!
    @IBOutlet weak var doctorImageView: UIImageView!
    @IBOutlet weak var bookingDateTitleLabel: UILabel!
    @IBOutlet weak var bookingDateLabel: UILabel!
    @IBOutlet weak var bookingTimeLabel: UILabel!
    @IBOutlet weak var bookingTimeTitleLabel: UILabel!
    @IBOutlet weak var bookingReasonTitleLabel: UILabel!
    @IBOutlet weak var bookingReasonLabel: UILabel!
    @IBOutlet weak var priceTitleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var policyTitleLabel: UILabel!
    @IBOutlet weak var policyLabel: UILabel!
    @IBOutlet weak var acceptButton: UIButton!
    @IBOutlet weak var declineButton: UIButton!
    @IBOutlet weak var videoButton: UIButton!
    @IBOutlet weak var paymentStatusLabel: UILabel!
    @IBOutlet weak var paymentTitleLabel: UILabel!
    @IBOutlet var buttonStackView: UIStackView!
    
    var viewModel = BookingHistoryViewModel()
    var bookingResultModel: BookingHistoryResultModel?
    var type = ""
    var historyType = ""
    var booking_id = ""
    var room_id = ""
    var user_id = ""
    var CallType = ""
    var isForCall = false
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    var adminData : AdminDataModel?
    var isFromChat = false
    //MARK: ZEGO BUTTON DECLARATION
    let videoBtn: ZegoSendCallInvitationButton = ZegoSendCallInvitationButton(ZegoInvitationType.videoCall.rawValue)
    let videooffBtn = UIButton()
   
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
        Utility.shared.startAnimation(viewController: self)
        self.configUI()
        
        //MARK: ZEGO BUTTON RESOURCEID DECLARATION
        videoBtn.resourceID = UserDefaults.standard.value(forKey: "zego_resourceID") as? String
        self.CallType = UserDefaults.standard.value(forKey: "CallType") as! String
        ZegoUIKitPrebuiltCallInvitationService.shared.delegate = self
    }
    func loadData() {
        //        Utility.shared.startAnimation(viewController: self)
        print("CallType:\(UserDefaults.standard.value(forKey: "CallType") as! String)")
        self.viewModel.viewBookingDetails(user_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), type: type, booking_id: self.booking_id, onSuccess: { (success) in
            if self.viewModel.historyModel?.result.count ?? 0 > 0 {
                self.bookingResultModel = self.viewModel.historyModel?.result.first
                
                //MARK: ZEGO INVITEESLIST DECLARATION
                self.videoBtn.delegate = self
                if UserDefaultModule.shared.getLoginData().type == "doctor"{
                    var inviteesList: [ZegoUIKitUser] = []
                    inviteesList.removeAll()
                    let user: ZegoUIKitUser = ZegoUIKitUser.init((self.bookingResultModel?.userId ?? ""), (self.bookingResultModel?.userName ?? ""))
                    inviteesList.append(user)
                    self.videoBtn.inviteeList = inviteesList
                }else{
                    var inviteesList: [ZegoUIKitUser] = []
                    inviteesList.removeAll()
                    let user: ZegoUIKitUser = ZegoUIKitUser.init((self.bookingResultModel?.doctorId ?? ""), (self.bookingResultModel?.userName ?? ""))
                    inviteesList.append(user)
                    self.videoBtn.inviteeList = inviteesList
                }
              
                self.loadUserData()
            }
            //            Utility.shared.stopAnimation(viewController: self)
        }) { (failure) in
            //            Utility.shared.stopAnimation(viewController: self)
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            if isLeft == 0 {
                if isForCall {
                    if UserDefaultModule.shared.getLoginData().type != "doctor" {
                        let pageObj = UserTabbarController()
                        self.appDelegate.setInitialViewController(initialView: pageObj)
                    }
                    else {
                        let pageObj = DoctorTabViewController()
                        self.appDelegate.setInitialViewController(initialView: pageObj)
                        
                    }
                }
                else {
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        //        self.navigationController?.setNavigationBarHidden(true, animated: true)
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: self)
    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    func configUI() {
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: Utility().language().value(forKey: "details") as? String ?? "", fColor: "White", fontName: fontRegular18, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        
        self.navigationController?.updateTransparantBackGround(false, vc: self)
        self.videoButton.cornerViewRadius()
        
        self.doctorImageView.contentMode = .scaleAspectFill
        self.doctorImageView.cornerViewRadius()
        self.doctorNameLabel.config(color: UIColor(named: "TitleColor"), font: fontsemi16, align: .left, text: "")
        self.specialityLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.locationLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.ratingCountLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.bookingDateTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "booking_date")
        self.bookingDateLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.bookingReasonTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "booking_reason")
        self.bookingReasonLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.bookingTimeTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "booking_time")
        self.bookingTimeLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.policyTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "cancellation")
        self.policyLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "")
        self.acceptButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "accept")
        self.chatButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "chat")
        self.prescriptionButton.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .right, title: "prescription")
        self.chatButton.cornerMiniumRadius()
        self.chatButton.backgroundColor = UIColor(named: "AppColor")
        self.acceptButton.cornerMiniumRadius()
        self.acceptButton.backgroundColor = UIColor(named: "AppColor")
        self.declineButton.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .center, title: "decline")
        self.declineButton.cornerMiniumRadius()
        self.declineButton.backgroundColor = UIColor(named: "BorderColor")
        self.payButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "pay")
        self.payButton.cornerMiniumRadius()
        self.payButton.backgroundColor = UIColor(named: "AppColor")
        self.payButton.isHidden = true
        self.videoVisitButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "video_visit")
        self.videoVisitButton.cornerMiniumRadius()
        self.videoVisitButton.backgroundColor = UIColor(named: "AppColor")
        self.videoVisitButton.isHidden = true
        self.videoButton.cornerViewRadius()
        self.priceTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "fees")
        self.priceLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.siteTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "sitecharges")
        self.siteLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.taxTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "tax")
        self.taxLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.totalTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "total")
        self.totalLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        self.paymentTitleLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "payment")
        self.paymentStatusLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .right, text: "")
        
        //MARK: ZEGOBUTTON FRAME SET
        self.videoBtn.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        self.videoBtn.tintColor = UIColor(named: "whitecolor")
        self.videoBtn.setImage(#imageLiteral(resourceName: "VideoIcon"), for: UIControl.State.normal)
        self.videoBtn.imageView?.tintColor = UIColor(named: "White")
        self.videoBtn.tag = 0
        self.videoBtn.delegate = self
        self.videoBtn.imageEdgeInsets = UIEdgeInsets(top: 3, left: 3, bottom: 3, right: 3)
        
        self.videooffBtn.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        self.videooffBtn.tintColor = UIColor(named: "whitecolor")
        self.videooffBtn.setImage(#imageLiteral(resourceName: "VideoIcon"), for: UIControl.State.normal)
        self.videooffBtn.imageView?.tintColor = UIColor(named: "White")
        self.videooffBtn.imageEdgeInsets = UIEdgeInsets(top: 3, left: 3, bottom: 3, right: 3)
        
        let stackview = UIStackView.init(arrangedSubviews: [self.videoBtn,self.videooffBtn])
        stackview.distribution = .fillEqually
        stackview.axis = .horizontal
        stackview.alignment = .center
        stackview.spacing = 10
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(customView: stackview)
        self.videoBtn.isHidden = true
        self.videooffBtn.isHidden = true
      
        self.loadUserData()
        self.loadData()
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            if (self.bookingResultModel?.deleteStatus ?? false) {
                let alert = UIAlertController(title: nil, message: (Utility.shared.language().value(forKey: "This account has been deleted") as? String ?? "This account has been deleted"), preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: (Utility.shared.language().value(forKey: "OK") as? String ?? "OK"), style: .cancel, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    func loadUserData() {
        self.wholeStackView.isHidden = true
        if self.bookingResultModel != nil {
            Utility.shared.stopAnimation(viewController: self)
            if (UserDefaultModule.shared.getLoginData().type ?? "").lowercased() != "doctor" {
                if (bookingResultModel?.slotBookingtype.lowercased() ?? "") == "videovisit" {
                    self.videoButton.isHidden = false
                }
                else {
                    self.videoButton.isHidden = true
                }
            }
            else {
                self.videoButton.isHidden = true
            }
            
            self.wholeStackView.isHidden = false
            if (UserDefaultModule.shared.getLoginData().type ?? "") == "user" {
                self.doctorNameLabel.text = "Dr.\(bookingResultModel?.userName ?? "")"
            }
            else {
                self.doctorNameLabel.text = bookingResultModel?.userName ?? ""
            }
            
            self.specialityLabel.text = bookingResultModel?.speciality ?? ""
            self.locationLabel.text = bookingResultModel?.location ?? ""
            self.payButton.setTitle("\(getLanguage["pay"] ?? "") \(self.bookingResultModel?.currency ?? "")\(self.bookingResultModel?.grandTotal ?? "0")", for: .normal)
            
            self.doctorImageView.sd_setImage(with: URL(string: (bookingResultModel?.userImage ?? "")), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
            self.doctorImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.profileAct)))
            //            let bookingDate = Date(timeIntervalSince1970: Double(self.bookingResultModel?.bookingDate ?? 0))
            let bookingDate = Date(timeIntervalSince1970: Double(self.bookingResultModel?.utcappstart ?? "") ?? 0)
            self.bookingDateLabel.text = (Utility.shared.convertTimeStampWithDateFormat1(timeStamp: "\((self.bookingResultModel?.bookingDate ?? 0))", dateFormat: "MMM dd,yyyy"))
            
            
            if (UserDefaultModule.shared.getLoginData().type ?? "") == "doctor" {
                self.bookingTimeLabel.text = bookingResultModel?.time ?? ""
            }else{
                print("Rockie2\(self.bookingResultModel?.time)")
                print("Rockie23\(self.bookingResultModel?.utcappstart)")
                print("Rockie1\(self.bookingTimeLabel.text)")
//                let correcttimezone = Double((self.bookingResultModel?.utcappstart)!)
//               let latedate =  Date(timeIntervalSince1970: Double(self.bookingResultModel?.utcappstart ?? "") ?? 0)
//                self.bookingTimeLabel.text = bookingResultModel?.time ?? ""
//                self.bookingTimeLabel.text = Utility.shared.utctoLocalDateTime23(timeStamp: "\(Date(timeIntervalSince1970: Double(self.bookingResultModel?.bookingDate ?? "") ?? 0))", type: "time", format: "HH:mm")
                self.bookingTimeLabel.text = Utility.shared.utctoLocalDateTime23(timeStamp: "\(self.bookingResultModel?.bookingDate ?? 0)", type: "time", format: "HH:mm")
//                self.bookingTimeLabel.text = Utility.shared.unixTimeStamptoDate(timeStamp: (self.bookingResultModel?.time)!)
                //            print("Rockie\(self.bookingTimeLabel.text )")
                
//                self.bookingTimeLabel.text = Double((bookingResultModel?.utcappstart))
            }
//            self.bookingTimeLabel.text = bookingResultModel?.time ?? ""
//            self.bookingTimeLabel.text = Utility.shared.c(timeStamp: "\((self.bookingResultModel?.utcappstart ))", type: "time", format: "HH:mm")
//            print("Rockie\(self.bookingTimeLabel.text )")
//            self.bookingTimeLabel.text = Ut/*ility.shared.utctoLocalDateTime(timeStamp: "\((bookingResultModel!.tim*/e ?? ""))", type: "time", format: "HH:mm")
            print("Rockie3\(self.bookingTimeLabel.text )")
            let reason: [String] = bookingResultModel?.bookingReason.map({$0.name}) ?? [String]()
            self.bookingReasonLabel.text = reason.joined(separator: ", ")
            self.priceLabel.text = "\(bookingResultModel?.currency ?? "")\(bookingResultModel?.consultFees ?? "0")"
            self.siteLabel.text = "\(bookingResultModel?.currency ?? "")\(bookingResultModel?.sitefees ?? "")"
            self.taxLabel.text = "\(bookingResultModel?.currency ?? "")\(bookingResultModel?.tax ?? "")"
            self.totalLabel.text = "\(bookingResultModel?.currency ?? "")\(bookingResultModel?.grandTotal ?? "0")"
            self.policyLabel.text = bookingResultModel?.content
            self.paymentStatusLabel.text = (getLanguage[(bookingResultModel?.orderstatus ?? "")] ?? (bookingResultModel?.orderstatus ?? "")).capitalized
            self.payButton.isHidden = true
            
            
            let timeZone = TimeZone(identifier: (bookingResultModel?.timezone ?? "0")) ?? TimeZone.current
            let currentDate = self.changeToSystemTimeZone(Date(), from: TimeZone.current, to: timeZone)
            print("TIMEZONETEST:\(timeZone)")
//            let calendar = Utility.UTCalendar
            let calendar = Calendar.current
            
            if type.lowercased() == "doctor" {
                self.declineButton.config(color: UIColor(named: "TitleColor"), font: regular14, align: .center, title: "decline")
            }
            else {
                self.declineButton.config(color: UIColor(named: "TitleColor"), font: regular14, align: .center, title: "cancel")
            }
            if (bookingResultModel?.type ?? "") == "current" {
                self.acceptButton.isHidden = true
                self.declineButton.isHidden = false
                
                if (bookingResultModel?.status.lowercased() ?? "") == "accepted" {
                    if (bookingResultModel?.paytoken ?? "") == "" && bookingResultModel?.bookingType.lowercased() == "request" {
                        self.declineButton.isHidden = false
                        self.videoVisitButton.isHidden = true
                        self.videoBtn.isHidden = true
                        if type.lowercased() != "doctor" {
                            self.payButton.isHidden = false
                        }
                        else {
                            self.declineButton.isHidden = true
                        }
                    }
                    else {
                        if (bookingResultModel?.slotBookingtype.lowercased() ?? "") == "videovisit" {
                            if self.CallType == "antmedia"{
                                self.videoVisitButton.alpha = 0.5
                                self.videoVisitButton.isHidden = false
                                self.videoBtn.isHidden = true
                                self.videooffBtn.isHidden = true
                            }else{
                                self.videooffBtn.alpha = 0.5
                                self.videooffBtn.isHidden = false
                                self.videooffBtn.addTarget(self, action: #selector(self.slotTimeNotMatchAct(_:)), for: .touchUpInside)
                                self.videoVisitButton.isHidden = true
                                self.videoBtn.isHidden = true
                            }
                            let toArray = (bookingResultModel?.time ?? "").components(separatedBy: ":")
                            if (toArray.count) > 1 {
                                var mins = (Int(toArray.last ?? "0") ?? 0)
                                var hours = (Int(toArray.first ?? "0") ?? 0)
                                
                                if mins < 5 {
                                    mins = 60-mins
                                }
                                else {
                                    mins = mins-5
                                }
                                
                                if mins == 60 {
                                    mins = 55
                                    if hours == 0 {
                                        hours = 23
                                    }
                                    else {
                                        hours = hours-1
                                    }
                                }
                                
                                if let toDate = calendar.date(bySettingHour: hours, minute: mins, second: 0, of: bookingDate) {
                                    if currentDate >= toDate {
                                        if self.CallType == "antmedia"{
                                            self.videoVisitButton.alpha = 1
                                            self.videoVisitButton.isHidden = false
                                            self.videoBtn.isHidden = true
                                            self.videooffBtn.isHidden = true
                                        }else{
                                            self.videoBtn.alpha = 1
                                            self.videoBtn.isHidden = false
                                            self.videoBtn.addTarget(self, action: #selector(self.rightBarButtonAct(_:)), for: .touchUpInside)
                                            self.videoVisitButton.isHidden = true
                                            self.videooffBtn.isHidden = true
                                        }
                                    }
                                }
                            }
                        }
                        self.declineButton.isHidden = false
                    }
                    if type.lowercased() != "doctor"{
                        if bookingResultModel?.bookingType.lowercased() == "request" {
                            self.declineButton.isHidden = true
                        }
                        else {
                            self.declineButton.isHidden = false
                        }
                    }else {
                        if bookingResultModel?.bookingType.lowercased() == "request" {
                            self.declineButton.isHidden = true
                        }
                        else {
                            self.declineButton.config(color: UIColor(named: "TitleColor"), font: regular14, align: .center, title: "cancel")
                            self.declineButton.isHidden = false
                        }
                    }
                }
                else if (bookingResultModel?.status.lowercased() ?? "") == "cancelled" || (bookingResultModel?.status.lowercased() ?? "") == "refunded"{
                    self.declineButton.isHidden = true
                    self.videoVisitButton.isHidden = true
                    self.videoBtn.isHidden = true
                    self.videooffBtn.isHidden = true
                    self.payButton.isHidden = true
                }
                else if (bookingResultModel?.status.lowercased() ?? "") == "declined" {
                    self.videoVisitButton.isHidden = true
                    self.videoBtn.isHidden = true
                    self.videooffBtn.isHidden = true
                    self.payButton.isHidden = true
                    self.declineButton.isHidden = true
                }
                else  {
                    self.payButton.isHidden = true
                    self.videoVisitButton.isHidden = true
                    self.videooffBtn.isHidden = true
                    self.videoBtn.isHidden = true
                    if type.lowercased() != "doctor"{
                        self.declineButton.config(color: UIColor(named: "TitleColor"), font: regular14, align: .center, title: "cancel")
                        self.declineButton.isHidden = false
                    }
                    else {
                        self.acceptButton.isHidden = false
                        self.declineButton.isHidden = false
                    }
                }
            }
            else {
                self.acceptButton.isHidden = true
                self.declineButton.isHidden = true
            }
            // Check if current date in reached check in date
            let toArray = (bookingResultModel?.time ?? "").components(separatedBy: ":")
            if let toDate = calendar.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: bookingDate) {
                print("Current Date \(currentDate)")
                print("toDate Date \(toDate)")
                if currentDate >= toDate {
                    self.payButton.isHidden = true
                    self.acceptButton.isHidden = true
                    self.declineButton.isHidden = true
                    self.chatButton.isHidden = false
                }
            }
            self.chatButton.isHidden = false
            self.prescriptionButton.isHidden = true
            if (bookingResultModel?.status.lowercased() ?? "") == "accepted" || (bookingResultModel?.status.lowercased() ?? "") == "completed" || (bookingResultModel?.status.lowercased() ?? "") == "paid"{
                if (bookingResultModel?.paytoken ?? "") == "" && bookingResultModel?.bookingType.lowercased() == "request" {
                    self.prescriptionButton.isHidden = true
                }
                else {
                    let toArray = (bookingResultModel?.time ?? "").components(separatedBy: ":")
                    var hours = (Int(toArray.first ?? "0") ?? 0)
                    var mins = (Int(toArray.last ?? "0") ?? 0)
                    if mins < 5 {
                        mins = 60-mins
                    }
                    else {
                        mins = mins-5
                    }
                    if mins == 60 {
                        mins = 55
                        if hours == 0 {
                            hours = 23
                        }
                        else {
                            hours = hours-1
                        }
                    }
                    if let toDate = calendar.date(bySettingHour: hours, minute: mins, second: 0, of: bookingDate) {
                        if currentDate >= toDate {
                            self.prescriptionButton.isHidden = false
                        }
                    }
                }
            }
        }
        else {
            self.wholeStackView.isHidden = true
        }
    }
    func changeToSystemTimeZone(_ date: Date, from: TimeZone, to: TimeZone = TimeZone.current) -> Date {
        let sourceOffset = from.secondsFromGMT(for: date)
        let destinationOffset = to.secondsFromGMT(for: date)
        let timeInterval = TimeInterval(destinationOffset - sourceOffset)
        return Date(timeInterval: timeInterval, since: date)
    }
    @objc func profileAct() {
        if (UserDefaultModule.shared.getLoginData().type) != "doctor" {
            if !(self.bookingResultModel?.deleteStatus ?? false) {
                let pageObj = DoctorDetailsViewController()
                pageObj.doctorID = (self.bookingResultModel?.doctorId ?? "")
                pageObj.type = (self.bookingResultModel?.speciality ?? "")
                self.navigationController?.pushViewController(pageObj, animated: true)
            }
        }
    }
    //MARK: ZEGOBUTTON ACTION
    @objc func rightBarButtonAct(_ sender: UIButton) {
        var userIDString = ""
        var username = ""
        if UserDefaultModule.shared.getLoginData().type == "doctor"{
            userIDString = self.bookingResultModel?.userId ?? ""
            username = self.bookingResultModel?.userName ?? ""
        }else{
            userIDString = self.bookingResultModel?.doctorId ?? ""
            username = "\(self.bookingResultModel?.userName ?? "")"
        }
        print("USERID:\(userIDString)")
        print("USERNAME:\(username)")
        let userIDList = userIDString.components(separatedBy: ",")
        var inviteesList: [ZegoUIKitUser] = []
        for userID in userIDList {
            let userName: String = String(format: "%@", username)
            if userID == "" {
                print("THIS ISSUE")
                continue
            }
            let user: ZegoUIKitUser = ZegoUIKitUser.init(userID, userName)
            inviteesList.append(user)
        }
        self.videoBtn.inviteeList = inviteesList
    }
    @objc func slotTimeNotMatchAct(_ sender: UIButton){
        let alert = UIAlertController(title: nil, message: getLanguage["Your Video Call timing is not matched with your booking time. kindly wait  till  your booked timing slot."] ?? "Your Video Call timing is not matched with your booking time. kindly wait  till  your booked timing slot.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "", style: .cancel, handler: { (UIAlertAction) in
        }))
        self.present(alert, animated: true, completion: nil)
    }
   
    @IBAction func chatButtonAct(_ sender: UIButton) {
        if isFromChat {
            self.navigationController?.popViewController(animated: true)
        }
        else {
            let pageObj = ChatViewController()
            pageObj.isFromBooking = true
            pageObj.id = (self.bookingResultModel?.bookingId ?? "")
            pageObj.userName = (self.bookingResultModel?.userName ?? "")
            pageObj.receiverImage = (self.bookingResultModel?.userImage ?? "")
            self.navigationController?.pushViewController(pageObj, animated: true)
        }
    }
    @IBAction func acceptButtonAct(_ sender: UIButton) {
        Utility.shared.startAnimation(viewController: self)
        self.viewModel.CancelBooking(user_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), type: self.type, booking_id: (self.bookingResultModel?.bookingId ?? ""), status: "accepted", onSuccess: { (success) in
            Utility.shared.stopAnimation(viewController: self)
            let alert = UIAlertController(title: nil, message: getLanguage[(self.viewModel.actionModel?.message ?? "")] ?? (self.viewModel.actionModel?.message ?? ""), preferredStyle: .alert)
            if success {
                alert.message = getLanguage[(self.viewModel.actionModel?.message ?? "")] ?? (self.viewModel.actionModel?.message ?? "")
            }
            alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "", style: .cancel, handler: { (UIAlertAction) in
                if success {
                    self.bookingResultModel?.status = "accepted"
                    self.loadUserData()
                }
            }))
            self.present(alert, animated: true, completion: nil)
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    
    @IBAction func payButtonAct(_ sender: UIButton) {
        let pageObj = PaymentViewController()
        let doctorDetails = DoctorResultModel(averageRating: (self.bookingResultModel?.rating ?? ""), bookingType: (self.bookingResultModel?.bookingType ?? ""), doctorId: (self.bookingResultModel?.doctorId ?? ""), doctorImage: (self.bookingResultModel?.userImage ?? ""), consultFees: (self.bookingResultModel?.consultFees ?? ""), slotBookingtype: (self.bookingResultModel?.slotBookingtype ?? ""))
        pageObj.doctorData = doctorDetails
        pageObj.bookingSlotModel = BookingSlotResultModel(consultFees: (self.bookingResultModel?.consultFees ?? ""), currency: (self.bookingResultModel?.currency ?? ""), grandTotal: (self.bookingResultModel?.grandTotal ?? ""), sitefees: (self.bookingResultModel?.sitefees ?? ""), tax: (self.bookingResultModel?.tax ?? ""), currencycode: (self.bookingResultModel?.tax ?? ""), price: (self.bookingResultModel?.price ?? ""), convertedcurrencycode: (self.bookingResultModel?.convertedcurrencycode ?? ""))
        pageObj.stripeKey = (self.bookingResultModel?.stripePublishkey ?? "")
        pageObj.doctor_id = (self.bookingResultModel?.doctorId ?? "")
        pageObj.booking_id = (self.bookingResultModel?.bookingId ?? "")
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    @IBAction func videoVisitButtonAct(_ sender: UIButton) {
        if sender.alpha == 1 {
            let pageobj = CallViewController()
            if type.lowercased() != "doctor" {
                pageobj.call_type = "request"
                pageobj.receiverId =  (self.bookingResultModel?.doctorId ?? "")
                pageobj.userType = type.lowercased()
                pageobj.chatData = self.bookingResultModel
                pageobj.senderFlag = true
                pageobj.modalPresentationStyle = .fullScreen
            }
            else {
                pageobj.call_type = "call"
                pageobj.receiverId =  self.bookingResultModel?.userId ?? ""
                pageobj.userType = type.lowercased()
                //            pageobj.random_id = random_id
                pageobj.chatData = self.bookingResultModel
                Utility.shared.startAnimation(viewController: self)
                
            }
            
            let callModel = CallViewModel()
            
            
            
            let dateStamp:TimeInterval = NSDate().timeIntervalSince1970
            let dateSt:Int = Int(dateStamp)
            
            callModel.checkChat(sender_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), room_id: "\(dateSt)\((UserDefaultModule.shared.getLoginData().userId ?? ""))",booking_id:self.booking_id, type: type.lowercased()) { (success) in
                if (callModel.statusModel?.status ?? false) && (callModel.statusModel?.call_status ?? "") == "create"{
                    pageobj.senderFlag = true
                }
                else {
                    pageobj.senderFlag = false
                    pageobj.viewType = "2"
                }
                pageobj.room_id = (callModel.statusModel?.room_id ?? "")
                pageobj.modalPresentationStyle = .fullScreen
                if (callModel.statusModel?.status ?? false) {
                    self.appDelegate.window?.rootViewController?.present(pageobj, animated: true, completion: nil)
                }
                else {
                    let alert = UIAlertController(title: nil, message: getLanguage[(callModel.statusModel?.message ?? "")] ?? (callModel.statusModel?.message ?? ""), preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                    self.present(alert, animated: true, completion: nil)
                }
                Utility.shared.stopAnimation(viewController: self)
            } onFailure: { (failure) in
                Utility.shared.stopAnimation(viewController: self)
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: getLanguage["Your Video Call timing is not matched with your booking time. kindly wait  till  your booked timing slot."] ?? "Your Video Call timing is not matched with your booking time. kindly wait  till  your booked timing slot.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "", style: .cancel, handler: { (UIAlertAction) in
            }))
            self.present(alert, animated: true, completion: nil)
        }
        
    }
    
    @IBAction func declineButtonAct(_ sender: UIButton) {
        Utility.shared.startAnimation(viewController: self)
        var cancelStatus = "cancelled"
        if UserDefaultModule.shared.getLoginData().type == "doctor"{
            cancelStatus = "declined"
        }
        self.viewModel.CancelBooking(user_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), type: self.type, booking_id: (self.bookingResultModel?.bookingId ?? ""), status: cancelStatus, onSuccess: { (success) in
            Utility.shared.stopAnimation(viewController: self)
            let alert = UIAlertController(title: nil, message: getLanguage[(self.viewModel.actionModel?.message ?? "")] ?? (self.viewModel.actionModel?.message ?? ""), preferredStyle: .alert)
            if success {
                alert.message = getLanguage[(self.viewModel.actionModel?.message ?? "")] ?? (self.viewModel.actionModel?.message ?? "")
            }
            alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "", style: .cancel, handler: { (UIAlertAction) in
                if success {
                    self.bookingResultModel?.status = "cancelled"
                    self.loadUserData()
                }
            }))
            self.present(alert, animated: true, completion: nil)
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    @IBAction func prescriptionButtonAct(_ sender: UIButton) {
        let pageObj = PrescriptionViewController()
        pageObj.booking_id = self.bookingResultModel?.bookingId ?? ""
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
}

extension BookingDetailsViewController: ZegoUIKitPrebuiltCallInvitationServiceDelegate, UITextFieldDelegate, ZegoSendCallInvitationButtonDelegate{
    
    func onPressed(_ errorCode: Int, errorMessage: String?, errorInvitees: [ZegoUIKitPrebuiltCall.ZegoCallUser]?) {
        var toastMessage: String?
        if errorCode != 0 {
            toastMessage = String(format: "Failed to send a call invitation. code: %d,message:%@",errorCode, errorMessage ?? "")
            self.view.makeToast(toastMessage, duration: 2.0, position: .center)
        } else {
            let errorInvitees: [ZegoCallUser]? = errorInvitees
            guard let errorInvitees = errorInvitees else { return }
            var errorUsers: String = ""
            var index: Int = 0
            for user in errorInvitees {
                if index > 4 {
                    errorUsers.append(contentsOf: "...")
                    break
                }
                if index == 0 {
                    errorUsers.append(contentsOf: String(format: "%@", user.id ?? ""))
                } else {
                    errorUsers.append(contentsOf: String(format: ",%@", user.id ?? ""))
                }
                index = index + 1
            }
            toastMessage = String(format: "User doesn't exist or is offline: %@", errorUsers)
            if errorInvitees.count > 0 {
                getCurrentViewController()?.view.makeToast(toastMessage, duration: 2.0, position: .center)
            }
        }
    }
    //MARK: -ZegoUIKitPrebuiltCallInvitationServiceDelegate
    func requireConfig(_ data: ZegoCallInvitationData) -> ZegoUIKitPrebuiltCallConfig {
        if data.type == .voiceCall {
            //MARK: GROUP VOICE CALL COMMAND LINE
            /*
             if data.invitees?.count ?? 0 > 1 {
             let config = ZegoUIKitPrebuiltCallConfig.groupVoiceCall()
             return config
             } else {
             */
            let config = ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall()
            config.topMenuBarConfig.isVisible = true
            config.topMenuBarConfig.buttons = [.minimizingButton]
            return config
            //      }
        } else {
            //MARK: GROUP Video CALL COMMAND LINE
            /*
             if data.invitees?.count ?? 0 > 1 {
             let config = ZegoUIKitPrebuiltCallConfig.groupVideoCall()
             return config
             } else {
             */
            let config = ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
            config.topMenuBarConfig.isVisible = true
            config.topMenuBarConfig.buttons = [.minimizingButton]
            return config
            //  }
        }
    }
    
    func onIncomingCallDeclineButtonPressed() {
        print("IncomingCallDeclined")
    }
    func onIncomingCallAcceptButtonPressed() {
        print("IncomingCallAccepted")
    }
    func onOutgoingCallCancelButtonPressed() {
        print("OutgoingCallCancel")
    }
    
    func onIncomingCallReceived(_ callID: String, caller: ZegoCallUser, callType: ZegoCallType, callees: [ZegoCallUser]?) {
        print("IncomingCallReceived")
    }
    func onIncomingCallCanceled(_ callID: String, caller: ZegoCallUser) {
        print("IncomingCallCanceled")
    }
    func onOutgoingCallAccepted(_ callID: String, callee: ZegoCallUser) {
        print("OutgoingCallAccepted")
    }
    
    func onOutgoingCallCutButtonPressed() {
        print("OutgoingCallCutButtonPressed")
    }
    func onOutgoingCallRejectedCauseBusy(_ callID: String, callee: ZegoCallUser) {
        if UserDefaultModule.shared.getLoginData().type == "doctor"{
            self.view.makeToast(getLanguage["\(self.bookingResultModel?.userName ?? "") on call with another doctor, please try again later"] ?? "\(self.bookingResultModel?.userName ?? "") on call with another doctor, please try again later")
        }else{
            self.view.makeToast(getLanguage["\(self.bookingResultModel?.userName ?? "") on call with another patient,please try again later"] ?? "\(self.bookingResultModel?.userName ?? "") on call with another patient,please try again later")
        }
        
    }
    func onOutgoingCallDeclined(_ callID: String, callee: ZegoCallUser) {
        print("OutgoingCallDeclined")
    }
    func onIncomingCallTimeout(_ callID: String,  caller: ZegoCallUser){
        print("IncomingCallTimeout")
    }
    func onOutgoingCallTimeout(_ callID: String, callees: [ZegoCallUser]) {
        print("OutgoingCallTimeout")
    }
    
    func getCurrentViewController() -> (UIViewController?) {
        var window = UIApplication.shared.keyWindow
        if window?.windowLevel != UIWindow.Level.normal{
            let windows = UIApplication.shared.windows
            for  windowTemp in windows{
                if windowTemp.windowLevel == UIWindow.Level.normal{
                    window = windowTemp
                    break
                }
            }
        }
        let vc = window?.rootViewController
        return currentViewController(vc)
    }
    
    func currentViewController(_ vc :UIViewController?) -> UIViewController? {
        if vc == nil {
            return nil
        }
        if let presentVC = vc?.presentedViewController {
            return currentViewController(presentVC)
        }
        else if let tabVC = vc as? UITabBarController {
            if let selectVC = tabVC.selectedViewController {
                return currentViewController(selectVC)
            }
            return nil
        }
        else if let naiVC = vc as? UINavigationController {
            return currentViewController(naiVC.visibleViewController)
        }
        else {
            return vc
        }
    }
}

