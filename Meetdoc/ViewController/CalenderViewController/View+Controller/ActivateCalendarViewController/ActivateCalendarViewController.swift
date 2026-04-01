//
//  ActivateCalendarViewController.swift
//  Meetdoc
//
//  Created by Hitasoft on 23/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
import Toast_Swift

class ActivateCalendarViewController: UIViewController {
    
    @IBOutlet weak var currencyTextField: UITextField!
    @IBOutlet weak var currencyTitleLabel: UILabel!
    @IBOutlet weak var currencyStackView: UIStackView!
    @IBOutlet weak var basePriceLabel: UILabel!
    @IBOutlet weak var dayOnButton: UIButton!
    @IBOutlet weak var dayOnLabel: UILabel!
    @IBOutlet weak var dayStackView: UIStackView!
    @IBOutlet weak var dayoffStackView: UIStackView!
    @IBOutlet weak var dayOnStackView: UIStackView!
    @IBOutlet weak var dayOffButton: UIButton!
    @IBOutlet weak var dayOffLabel: UILabel!
    @IBOutlet weak var bookingTypeStackView: UIStackView!
    @IBOutlet weak var bookingTitleLabel: UILabel!
    @IBOutlet weak var instantSelectButton: UIButton!
    @IBOutlet weak var instantTitleButton: UIButton!
    @IBOutlet weak var requestSelectButton: UIButton!
    @IBOutlet weak var requestTitleButton: UIButton!
    //    @IBOutlet weak var slotStackView: UIStackView!
    //    @IBOutlet weak var slotTitleLabel: UILabel!
    //    @IBOutlet weak var addSlotButton: UIButton!
    //    @IBOutlet weak var slotTableView: UITableView!
    @IBOutlet weak var mondaychkbtn: UIButton!
    @IBOutlet weak var mondayTitleLbl: UILabel!
    @IBOutlet weak var addslotbtn1: UIButton!
    @IBOutlet weak var mondayslotStackView: UIStackView!
    @IBOutlet weak var mondaytableview: UITableView!
    @IBOutlet weak var tuesdaychkbtn: UIButton!
    @IBOutlet weak var tuesdayTitleLbl: UILabel!
    @IBOutlet weak var addslotbtn2: UIButton!
    @IBOutlet weak var tuesdayStackview: UIStackView!
    @IBOutlet weak var tuesdaytableview: UITableView!
    @IBOutlet weak var wednesdaychkbtn: UIButton!
    @IBOutlet weak var wednesdayTitleLbl: UILabel!
    @IBOutlet weak var wednesdayStackview: UIStackView!
    @IBOutlet weak var addslotbtn3: UIButton!
    @IBOutlet weak var wednesdaytableview: UITableView!
    
    @IBOutlet weak var thursdaychkbtn: UIButton!
    @IBOutlet weak var thursdayTitleLbl: UILabel!
    @IBOutlet weak var thursdayStackview: UIStackView!
    @IBOutlet weak var addslotbtn4: UIButton!
    @IBOutlet weak var thursdaytableview: UITableView!
    
    @IBOutlet weak var fridaychkbtn: UIButton!
    @IBOutlet weak var fridayTitleLbl: UILabel!
    @IBOutlet weak var addslotbtn5: UIButton!
    
    @IBOutlet weak var fridayStackview: UIStackView!
    
    @IBOutlet weak var fridaytableView: UITableView!
    @IBOutlet weak var saturdaychkbtn: UIButton!
    @IBOutlet weak var saturdayTitleLbl: UILabel!
    @IBOutlet weak var saturdayStackview: UIStackView!
    @IBOutlet weak var saturdaytableView: UITableView!
    @IBOutlet weak var addslotbtn6: UIButton!
    
    @IBOutlet weak var sundaychkbtn: UIButton!
    @IBOutlet weak var sundayTitleLbl: UILabel!
    @IBOutlet weak var addslotbtn7: UIButton!
    
    @IBOutlet weak var sundayStackview: UIStackView!
    @IBOutlet weak var sundaytableView: UITableView!
    @IBOutlet weak var tableViewHeightConst: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst1: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst2: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst3: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst4: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst5: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightConst6: NSLayoutConstraint!
    @IBOutlet weak var consultingFeeStackView: UIStackView!
    @IBOutlet weak var consultingFeeTitleLabel: UILabel!
    @IBOutlet weak var consultingFeeTextField: UITextField!
    @IBOutlet weak var consultTimeStackView: UIStackView!
    @IBOutlet weak var consultTimeTitleLabel: UILabel!
    @IBOutlet weak var consultTimeTextField: UITextField!
    @IBOutlet weak var holidayStackView: UIStackView!
    @IBOutlet weak var holidayTitleLabel: UILabel!
    // @IBOutlet weak var holidayCollectionView: UICollectionView!
    @IBOutlet weak var cancellationStackView: UIStackView!
    @IBOutlet weak var cancellationTitleLabel: UILabel!
    @IBOutlet weak var SlottitleLbl: UILabel!
    @IBOutlet weak var cancellationTextField: UITextField!
    @IBOutlet weak var activateDetailsStackView: UIStackView!
    @IBOutlet weak var saveButton: UIButton!
    
    var holidayArray = [["S", "sunday"], ["M", "monday"], ["T", "tuesday"], ["W", "wednesday"], ["T", "thursday"], ["F", "friday"], ["S", "saturday"]]
    var pickerArray = [5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60]
    var viewModel = CalendarViewModel()
    var calenderData = ActivateCalendarResultModel()
    var isFromEdit = false
    var selectedOffDate = [Int]()
    var days = ""
    var settingViewModel = SettingViewModel()
    let nextIcon = UIImageView()
    var bookedDateArray = [Int]()
    var MondayIsValid = false
    var TuesdayIsValid = false
    var WednesdayIsValid = false
    var ThursdayIsValid = false
    var FridayIsValid = false
    var SaturdayIsValid = false
    var SundayIsValid = false
    //Check_Sel
    var stripe_currency: [String: Double] = ["USD": 0.50, "AUD": 0.50, "BGN": 1.00, "BRL": 0.50, "CAD": 0.50, "CHF": 0.50, "CZK": 15.00, "DKK": 2.50, "EUR": 0.50, "GBP": 0.30, "HKD": 4.00, "HUF":175.00, "INR": 0.50, "JPY": 50, "MXN": 10, "MYR": 2, "NOK": 3.00, "NZD": 0.50, "PLN": 2.00, "RON": 2.00, "SEK": 3.00, "SGD": 0.50]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.configUI()
        // Do any additional setup after loading the view.
    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)
        self.currencyTextField.text = selectedCurrency.currencyCode
        if self.stripe_currency.contains(where: {$0.key == selectedCurrency.currencyCode}){
            let val = self.stripe_currency.filter { (key, value) -> Bool in
                return key == selectedCurrency.currencyCode
            }
            print("valval: \(val)")
            self.basePriceLabel.text = "\(getLanguage["base_price"] ?? "base_price"): \(val.first?.value ?? 0.0)"
        }
        else {
            self.basePriceLabel.text = "\(getLanguage["base_price"] ?? "base_price"): 10.00"
        }
    }
    func loadCurrency() {
        DispatchQueue.main.async {
            self.view.addSubview(indicatorView)
            Utility.shared.startAnimation(viewController: self)
            self.settingViewModel.getCurrencyList(user_id: (UserDefaultModule.shared.getLoginData().userId ?? "")) { (success) in
                if (self.settingViewModel.currencyData?.defaultCurrency ?? "") != "" && (self.settingViewModel.currencyData?.currencylist.count ?? 0) > 0 {
                    selectedCurrency = self.settingViewModel.currencyData?.currencylist.filter({($0.currencyId ?? "") == (self.settingViewModel.currencyData?.defaultCurrency ?? "")}).first ?? Currencylist()
                    self.currencyTextField.text = selectedCurrency.currencyCode
                    if self.stripe_currency.contains(where: {$0.key == selectedCurrency.currencyCode}){
                        let val = self.stripe_currency.filter { (key, value) -> Bool in
                            return key == selectedCurrency.currencyCode
                        }
                        print("valval: \(val)")
                        self.basePriceLabel.text = "\(getLanguage["base_price"] ?? "base_price"): \(val.first?.value ?? 0.0)"
                    }
                    else {
                        self.basePriceLabel.text = "\(getLanguage["base_price"] ?? "base_price"): 10.00"
                    }
                    //                    self.basePriceLabel.text = "\(getLanguage["base_price"] ?? "base_price"): 10.00"
                    Utility.shared.stopAnimation(viewController: self)
                }
            } onFailure: { (failure) in
                Utility.shared.stopAnimation(viewController: self)
            }
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)
    }
    func configUI() {
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: Utility().language().value(forKey: "activate_callendar") as? String ?? "", fColor: "White", fontName: fontRegular18, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        self.mondaytableview.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.tuesdaytableview.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.wednesdaytableview.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.thursdaytableview.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.fridaytableView.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.saturdaytableView.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.sundaytableView.register(UINib(nibName: "SlotTableViewCell", bundle: nil), forCellReuseIdentifier: "SlotTableViewCell")
        self.holidayStackView.isHidden = true
        self.dayOffLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "dayoff")
        self.dayOffButton.imageView?.tintColor = UIColor(named: "SubTitleColor")
        self.dayOnLabel.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, text: "day_on")
        self.SlottitleLbl.config(color: UIColor(named:"TitleColor"), font: regular14, align: .left, text: "slots")
        self.bookingTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "booking_type")
        self.instantTitleButton.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, title: "instant")
        self.requestTitleButton.config(color: UIColor(named: "SubTitleColor"), font: regular14, align: .left, title: "request")
        self.mondayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "monday")
        self.tuesdayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "tuesday")
        self.wednesdayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "wednesday")
        self.thursdayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "thursday")
        self.fridayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "friday")
        self.saturdayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "saturday")
        self.sundayTitleLbl.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "sunday")
        self.addslotbtn1.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn2.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn3.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn4.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn5.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn6.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        self.addslotbtn7.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, title: "add_slot")
        
        self.consultingFeeTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "stripe")
        self.consultingFeeTextField.config(color: UIColor(named: "SubTitleColor"), align: .left, placeHolder: "", Font: regular14, setBorder: true)
        self.currencyTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "currency")
        self.basePriceLabel.config(color: UIColor(named: "AppColor"), font: regular14, align: .left, text: "base_price")
        self.basePriceLabel.isHidden = true
        self.currencyTextField.config(color: UIColor(named: "SubTitleColor"), align: .center, placeHolder: "", Font: regular14, setBorder: false)
        self.currencyTextField.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.currencyGestureAct(_:))))
        self.consultTimeTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "consult_time")
        self.consultTimeTextField.config(color: UIColor(named: "SubTitleColor"), align: .left, placeHolder: "", Font: regular14, setBorder: true)
        self.holidayTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "holiday")
        self.cancellationTitleLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "cancellation")
        self.cancellationTextField.config(color: UIColor(named: "SubTitleColor"), align: .left, placeHolder: "choose_cancel_policy", Font: regular14, setBorder: true)
        self.saveButton.config(color: UIColor(named: "White"), font: regular14, align: .center, title: "save")
        self.saveButton.cornerViewMiniumRadius()
        self.saveButton.backgroundColor = UIColor(named: "AppColor")
        if self.isFromEdit {
            self.dayStackView.isHidden = false
            self.activateDetailsStackView.isHidden = true
            self.saveButton.isHidden = true
        }
        else {
            self.dayStackView.isHidden = true
            self.activateDetailsStackView.isHidden = false
            self.saveButton.isHidden = false
        }
        self.addslotbtn1.isHidden = true
        self.addslotbtn2.isHidden = true
        self.addslotbtn3.isHidden = true
        self.addslotbtn4.isHidden = true
        self.addslotbtn5.isHidden = true
        self.addslotbtn6.isHidden = true
        self.addslotbtn7.isHidden = true
        self.mondayslotStackView.isHidden = true
        self.tuesdayStackview.isHidden = true
        self.wednesdayStackview.isHidden = true
        self.thursdayStackview.isHidden = true
        self.fridayStackview.isHidden = true
        self.saturdayStackview.isHidden = true
        self.sundayStackview.isHidden = true
        let datePickerView = UIPickerView()
        datePickerView.delegate = self
        self.loadData()
        self.consultTimeTextField.inputView = datePickerView
        self.loadCurrency()
        let button = UIButton(type: .custom)
        button.isUserInteractionEnabled = false
        button.frame = CGRect(x: 0, y: CGFloat(0), width: CGFloat(40), height: CGFloat(40))
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        button.setImage(#imageLiteral(resourceName: "next"), for: .normal)
        button.imageView?.tintColor = UIColor(named: "SubTitleColor") ?? .white
        if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
            button.transform = CGAffineTransform(scaleX: -1, y: 1)
            self.cancellationTextField.leftViewMode = .always
            self.cancellationTextField.leftView = button
        }
        else {
            self.cancellationTextField.rightViewMode = .always
            self.cancellationTextField.rightView = button
        }
    }
    @objc func currencyGestureAct(_ sender: UITapGestureRecognizer) {
        self.currencyTextField.resignFirstResponder()
        let pageObj = SettingTableViewController()
        pageObj.titleString = "currency"
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    func loadData() {
        //        if let calenderModel = self.calenderData {
        if self.calenderData.monday.count != 0 {
            self.mondaychkbtn.tag = 1
            self.mondaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn1.isHidden = false
            self.mondayslotStackView.isHidden = false
            self.mondaytableview.reloadData()
            self.days = "mon"
            //  DispatchQueue.main.async {
            self.updateViewConstraints()
            //}
        }
        if self.calenderData.tuesday.count != 0 {
            self.tuesdaytableview.reloadData()
            self.tuesdaychkbtn.tag = 1
            self.tuesdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn2.isHidden = false
            self.tuesdayStackview.isHidden = false
            self.days = "tue"
            //  DispatchQueue.main.async {
            self.updateViewConstraints()
            //}
        }
        if self.calenderData.wednesday.count != 0 {
            self.wednesdaytableview.reloadData()
            self.wednesdaychkbtn.tag = 1
            self.wednesdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn3.isHidden = false
            self.wednesdayStackview.isHidden = false
            self.days = "wed"
            //   DispatchQueue.main.async {
            self.updateViewConstraints()
            // }
        }
        if self.calenderData.thursday.count != 0 {
            self.thursdaytableview.reloadData()
            self.thursdaychkbtn.tag = 1
            self.thursdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn4.isHidden = false
            self.thursdayStackview.isHidden = false
            self.days = "thu"
            //   DispatchQueue.main.async {
            self.updateViewConstraints()
            // }
        }
        if self.calenderData.friday.count != 0 {
            self.fridaytableView.reloadData()
            self.fridaychkbtn.tag = 1
            self.fridaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn5.isHidden = false
            self.fridayStackview.isHidden = false
            self.days = "fri"
            //  DispatchQueue.main.async {
            self.updateViewConstraints()
            // }
        }
        if self.calenderData.saturday.count != 0 {
            self.saturdaytableView.reloadData()
            self.saturdaychkbtn.tag = 1
            self.saturdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn6.isHidden = false
            self.saturdayStackview.isHidden = false
            self.days = "sat"
            // DispatchQueue.main.async {
            self.updateViewConstraints()
            //}
        }
        if self.calenderData.sunday.count != 0{
            self.sundaytableView.reloadData()
            self.sundaychkbtn.tag = 1
            self.sundaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn7.isHidden = false
            self.sundayStackview.isHidden = false
            self.days = "sun"
            //DispatchQueue.main.async {
            self.updateViewConstraints()
            //  }
        }
        
        if self.calenderData.consultTime == "0" || self.calenderData.consultTime == "" {
            self.consultTimeTextField.text = ""
            self.calenderData.consultTime = ""
        }
        else {
            self.consultTimeTextField.text = "\(self.calenderData.consultTime ?? "") Mins"
        }
        if (self.calenderData.consultFees ?? 0) != 0 {
            self.consultingFeeTextField.text = "\(self.calenderData.consultFees ?? 0)"
        }
        // self.holidayCollectionView.reloadData()
        if self.calenderData.bookingType == "instant" {
            self.bookingTypeButtonAct(self.instantTitleButton)
        }
        else if self.calenderData.bookingType == "request" {
            self.bookingTypeButtonAct(self.requestTitleButton)
        }
        if self.calenderData.policyId != "" {
            self.cancellationTextField.text = self.calenderData.policyName
        }
    }
    override func updateViewConstraints() {
        print("7")
        if(self.days == "mon")
        {
            if Int(self.mondaytableview.contentSize.height) < (self.calenderData.monday.count*127) {
                tableViewHeightConst.constant = CGFloat(self.calenderData.monday.count*127)
            }
            else {
                tableViewHeightConst.constant = (self.mondaytableview.contentSize.height)
            }
            if tableViewHeightConst.constant == 0 {
                self.mondaytableview.isHidden = true
            }
            else {
                self.mondaytableview.isHidden = false
            }
        }
        else if(self.days == "tue")
        {
            if Int(self.tuesdaytableview.contentSize.height) < (self.calenderData.tuesday.count*127) {
                tableViewHeightConst1.constant = CGFloat(self.calenderData.tuesday.count*127)
            }
            else {
                tableViewHeightConst1.constant = (self.tuesdaytableview.contentSize.height)
            }
            if tableViewHeightConst1.constant == 0 {
                self.tuesdaytableview.isHidden = true
            }
            else {
                self.tuesdaytableview.isHidden = false
            }
        }
        else if(self.days == "wed")
        {
            if Int(self.wednesdaytableview.contentSize.height) < (self.calenderData.wednesday.count*127) {
                tableViewHeightConst2.constant = CGFloat(self.calenderData.wednesday.count*127)
                print("2")
            }
            else {
                tableViewHeightConst2.constant = (self.wednesdaytableview.contentSize.height)
                print("3")
            }
            if tableViewHeightConst2.constant == 0 {
                self.wednesdaytableview.isHidden = true
                print("4")
            }
            else {
                self.wednesdaytableview.isHidden = false
                print("5")
            }
        }
        else if(self.days == "thu")
        {
            if Int(self.thursdaytableview.contentSize.height) < (self.calenderData.thursday.count*127) {
                tableViewHeightConst3.constant = CGFloat(self.calenderData.thursday.count*127)
            }
            else {
                tableViewHeightConst3.constant = (self.thursdaytableview.contentSize.height)
            }
            if tableViewHeightConst3.constant == 0 {
                self.thursdaytableview.isHidden = true
            }
            else {
                self.thursdaytableview.isHidden = false
            }
        }
        if(self.days == "fri")
        {
            if Int(self.fridaytableView.contentSize.height) < (self.calenderData.friday.count*127) {
                tableViewHeightConst4.constant = CGFloat(self.calenderData.friday.count*127)
            }
            else {
                tableViewHeightConst4.constant = (self.fridaytableView.contentSize.height)
            }
            if tableViewHeightConst4.constant == 0 {
                self.fridaytableView.isHidden = true
            }
            else {
                self.fridaytableView.isHidden = false
            }
        }
        else if(self.days == "sat")
        {
            if Int(self.saturdaytableView.contentSize.height) < (self.calenderData.saturday.count*127) {
                tableViewHeightConst5.constant = CGFloat(self.calenderData.saturday.count*127)
            }
            else {
                tableViewHeightConst5.constant = (self.saturdaytableView.contentSize.height)
            }
            if tableViewHeightConst.constant == 0 {
                self.saturdaytableView.isHidden = true
            }
            else {
                self.saturdaytableView.isHidden = false
            }
        }
        else if(self.days == "sun")
        {
            if Int(self.sundaytableView.contentSize.height) < (self.calenderData.sunday.count*127) {
                tableViewHeightConst6.constant = CGFloat(self.calenderData.sunday.count*127)
            }
            else {
                tableViewHeightConst6.constant = (self.sundaytableView.contentSize.height)
            }
            if tableViewHeightConst.constant == 0 {
                self.sundaytableView.isHidden = true
            }
            else {
                self.sundaytableView.isHidden = false
            }
        }
        
        super.updateViewConstraints()
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            if isLeft == 0 {
                var minPrice = Double(10)
                if self.stripe_currency.contains(where: {$0.key == selectedCurrency.currencyCode}){
                    let val = self.stripe_currency.filter { (key, value) -> Bool in
                        return key == selectedCurrency.currencyCode
                    }
                    print("valval: \(val)")
                    minPrice = (val.first?.value ?? 0.0)
                }
                if !self.saveButton.isHidden {
                    if Double(self.calenderData.consultFees ?? 0) < minPrice {
                        let message = (getLanguage["enter_valid_consulting_fee"] ?? "enter_valid_consulting_fee")
                        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                        self.navigationController?.present(alert, animated: true, completion: nil)
                    }
                    else {
                        calenderData.monday = [SlotModel]()
                        calenderData.tuesday = [SlotModel]()
                        calenderData.wednesday = [SlotModel]()
                        calenderData.thursday = [SlotModel]()
                        calenderData.friday = [SlotModel]()
                        calenderData.wednesday = [SlotModel]()
                        calenderData.friday = [SlotModel]()
                        self.navigationController?.popViewController(animated: true)
                    }
                }
                else {
                    calenderData.monday = [SlotModel]()
                    calenderData.tuesday = [SlotModel]()
                    calenderData.wednesday = [SlotModel]()
                    calenderData.thursday = [SlotModel]()
                    calenderData.friday = [SlotModel]()
                    calenderData.saturday = [SlotModel]()
                    calenderData.sunday = [SlotModel]()
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    @IBAction func addSlotButtonAct(_ sender: UIButton) {
        if self.calenderData.monday.count < 5 {
            self.calenderData.monday.append(SlotModel())
            self.mondaytableview.reloadData()
            self.days = "mon"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct2(_ sender: UIButton) {
        if self.calenderData.tuesday.count < 5 {
            self.calenderData.tuesday.append(SlotModel())
            self.tuesdaytableview.reloadData()
            self.days = "tue"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct3(_ sender: UIButton) {
        if self.calenderData.wednesday.count < 5 {
            self.calenderData.wednesday.append(SlotModel())
            self.wednesdaytableview.reloadData()
            self.days = "wed"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct4(_ sender: UIButton) {
        if self.calenderData.thursday.count < 5 {
            self.calenderData.thursday.append(SlotModel())
            self.thursdaytableview.reloadData()
            self.days = "thu"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct5(_ sender: UIButton) {
        if self.calenderData.friday.count < 5 {
            self.calenderData.friday.append(SlotModel())
            self.fridaytableView.reloadData()
            self.days = "fri"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct6(_ sender: UIButton) {
        if self.calenderData.saturday.count < 5 {
            self.calenderData.saturday.append(SlotModel())
            self.saturdaytableView.reloadData()
            self.days = "sat"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func addSlotButtonAct7(_ sender: UIButton) {
        if self.calenderData.sunday.count < 5 {
            self.calenderData.sunday.append(SlotModel())
            self.sundaytableView.reloadData()
            self.days = "sun"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            let alert = UIAlertController(title: nil, message: (getLanguage["Maximum slots reached"] ?? "Maximum slots reached"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    @IBAction func termsButtonAct(_ sender: UIButton) {
        if sender.tag == 0 {
            self.mondaychkbtn.tag = 1
            self.mondaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn1.isHidden = false
            self.mondayslotStackView.isHidden = false
            if self.calenderData.monday.count == 0{
                self.calenderData.monday.append(SlotModel())
            }
            self.mondaytableview.reloadData()
            self.days = "mon"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.mondaychkbtn.tag = 0
            self.mondaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn1.isHidden = true
            self.mondayslotStackView.isHidden = true
            self.calenderData.monday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct2(_ sender: UIButton) {
        if sender.tag == 0 {
            self.tuesdaychkbtn.tag = 1
            self.tuesdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn2.isHidden = false
            self.tuesdayStackview.isHidden = false
            if self.calenderData.tuesday.count == 0{
                self.calenderData.tuesday.append(SlotModel())
            }
            self.tuesdaytableview.reloadData()
            self.days = "tue"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.tuesdaychkbtn.tag = 0
            self.tuesdaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn2.isHidden = true
            self.tuesdayStackview.isHidden = true
            self.calenderData.tuesday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct3(_ sender: UIButton) {
        if sender.tag == 0 {
            self.wednesdaychkbtn.tag = 1
            self.wednesdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn3.isHidden = false
            self.wednesdayStackview.isHidden = false
            if self.calenderData.wednesday.count == 0{
                self.calenderData.wednesday.append(SlotModel())
            }
            self.wednesdaytableview.reloadData()
            self.days = "wed"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.wednesdaychkbtn.tag = 0
            self.wednesdaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn3.isHidden = true
            self.wednesdayStackview.isHidden = true
            self.calenderData.wednesday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct4(_ sender: UIButton) {
        if sender.tag == 0 {
            self.thursdaychkbtn.tag = 1
            self.thursdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn4.isHidden = false
            self.thursdayStackview.isHidden = false
            if self.calenderData.thursday.count == 0{
                self.calenderData.thursday.append(SlotModel())
            }
            self.thursdaytableview.reloadData()
            self.days = "thu"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.thursdaychkbtn.tag = 0
            self.thursdaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn4.isHidden = true
            self.thursdayStackview.isHidden = true
            self.calenderData.thursday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct5(_ sender: UIButton) {
        if sender.tag == 0 {
            self.fridaychkbtn.tag = 1
            self.fridaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn5.isHidden = false
            self.fridayStackview.isHidden = false
            if self.calenderData.friday.count == 0{
                self.calenderData.friday.append(SlotModel())
            }
            self.fridaytableView.reloadData()
            self.days = "fri"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.fridaychkbtn.tag = 0
            self.fridaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn5.isHidden = true
            self.fridayStackview.isHidden = true
            self.calenderData.friday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct6(_ sender: UIButton) {
        if sender.tag == 0 {
            self.saturdaychkbtn.tag = 1
            self.saturdaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn6.isHidden = false
            self.saturdayStackview.isHidden = false
            if self.calenderData.saturday.count == 0{
                self.calenderData.saturday.append(SlotModel())
            }
            self.saturdaytableView.reloadData()
            self.days = "sat"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.saturdaychkbtn.tag = 0
            self.saturdaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn6.isHidden = true
            self.saturdayStackview.isHidden = true
            self.calenderData.saturday.removeAll()
        }
        
    }
    @IBAction func termsButtonAct7(_ sender: UIButton) {
        if sender.tag == 0 {
            self.sundaychkbtn.tag = 1
            self.sundaychkbtn.setImage(UIImage(named: "Check_Sel"), for: .normal)
            self.addslotbtn7.isHidden = false
            self.sundayStackview.isHidden = false
            if self.calenderData.sunday.count == 0{
                self.calenderData.sunday.append(SlotModel())
            }
            self.sundaytableView.reloadData()
            self.days = "sun"
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        else {
            self.sundaychkbtn.tag = 0
            self.sundaychkbtn.setImage(UIImage(named: "Check_UnSel"), for: .normal)
            self.addslotbtn7.isHidden = true
            self.sundayStackview.isHidden = true
            self.calenderData.sunday.removeAll()
        }
        
    }
    @IBAction func cancellationTextFieldAct(_ sender: UITextField) {
        sender.resignFirstResponder()
        let pageObj = CancellationViewController()
        pageObj.delegate = self
        pageObj.selectedID = self.calenderData.policyId
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    @IBAction func dayOffButtonAct(_ sender: UIButton) {
        var isBooking = false
        print(self.selectedOffDate)
        for date in self.selectedOffDate {
            if !self.calenderData.offdate.contains(date) {
                let selected = Date(timeIntervalSince1970: Double(date))
                for avl in self.calenderData.booked_dates {
                    let startAvlDate = Date(timeIntervalSince1970: Double(avl))
                    print("StartDate:\(selected.onlyDate)")
                    print("TestDate:\(startAvlDate.onlyDate)")
                    if (selected.onlyDate == startAvlDate.onlyDate) {
                        print(selected)
                        isBooking = true
                    }
                }
                
                let getDate = Date(timeIntervalSince1970: Double(date))
                let ConvertLocalToUTC = Utility.calendar.date(bySettingHour: 0, minute: 0, second: 0, of: getDate)!
                let TimeZoneOffset =  TimeZone.current.secondsFromGMT()
                let converttimeStamp = Int(ConvertLocalToUTC.timeIntervalSince1970 + Double(TimeZoneOffset))
                
                print("UTCTimeStamp-->\(converttimeStamp)")
                print("ConvertLocalToUTC-->\(Date(timeIntervalSince1970: Double(converttimeStamp)))")
                
                //                self.calenderData.offdate.append(date)
                self.calenderData.offdate.append(converttimeStamp)
            }
        }
        self.dayOnButton.setImage(#imageLiteral(resourceName: "Check_UnSel"), for: .normal)
        sender.setImage(#imageLiteral(resourceName: "Check_Sel"), for: .normal)
        if isBooking {
            let alert = UIAlertController(title: nil, message: (getLanguage["Are you sure want to cancel the bookings"] ?? "Are you sure want to cancel the bookings"), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK"), style: .default, handler: { (UIAlertAction) in
                self.dayOffAct()
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: { (UIAlertAction) in
                self.calenderData.offdate.removeAll()
                sender.setImage(#imageLiteral(resourceName: "Check_UnSel"), for: .normal)
            }))
            self.present(alert, animated: true, completion: nil)
        }
        else {
            self.dayOffAct()
        }
    }
    @IBAction func dayOnButtonAct(_ sender: UIButton) {
        //        self.calenderData.offdate = [Int]()
        for date in self.selectedOffDate {
            
            let selcoffdate = Date(timeIntervalSince1970: Double(date))
            let TimeZoneOffset = TimeZone.current.secondsFromGMT()
            let finalOffdateVal = Int(selcoffdate.timeIntervalSince1970 + Double(TimeZoneOffset))
            print("finalOffdateVal-->\(finalOffdateVal)")
            
            if self.calenderData.offdate.contains(finalOffdateVal) {
                self.calenderData.offdate.removeAll(where: {$0 == finalOffdateVal})
            }
        }
        self.dayOffButton.setImage(#imageLiteral(resourceName: "Check_UnSel"), for: .normal)
        sender.setImage(#imageLiteral(resourceName: "Check_Sel"), for: .normal)
        self.dayOffAct()
    }
    func dayOffAct() {
        Utility.shared.startAnimation(viewController: self)
        self.viewModel.setCalendarSetting(user_id: UserDefaultModule.shared.getLoginData().userId, caledarData: self.calenderData, onSuccess: { (success) in
            Utility.shared.stopAnimation(viewController: self)
            var message = (getLanguage[(self.viewModel.setCalenderModel?.message ?? "")] ?? (self.viewModel.setCalenderModel?.message ?? ""))
            if success {
                message = getLanguage["successfully saved"] ?? "successfully saved"
            }
            let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "", style: .cancel, handler: { (UIAlertAction) in
                if success {
                    isCalendar = true
                    self.navigationController?.popViewController(animated: true)
                }
            }))
            self.present(alert, animated: true, completion: nil)
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    @IBAction func bookingTypeButtonAct(_ sender: UIButton) {
        self.instantSelectButton.setImage(#imageLiteral(resourceName: "radio_UnSel"), for: .normal)
        self.instantTitleButton.setTitleColor((UIColor(named: "TitleColor") ?? UIColor.white), for: .normal)
        self.requestSelectButton.setImage(#imageLiteral(resourceName: "radio_UnSel"), for: .normal)
        self.requestTitleButton.setTitleColor((UIColor(named: "TitleColor") ?? UIColor.white), for: .normal)
        
        if sender == instantSelectButton || sender == instantTitleButton {
            self.calenderData.bookingType = "instant"
            self.instantSelectButton.setImage(#imageLiteral(resourceName: "radio_Sel"), for: .normal)
            self.instantTitleButton.setTitleColor((UIColor(named: "AppColor") ?? UIColor.white), for: .normal)
        }
        else {
            self.calenderData.bookingType = "request"
            self.requestSelectButton.setImage(#imageLiteral(resourceName: "radio_Sel"), for: .normal)
            self.requestTitleButton.setTitleColor((UIColor(named: "AppColor") ?? UIColor.white), for: .normal)
        }
    }
    @IBAction func saveButtonAct(_ sender: UIButton) {
        self.calenderData.consultFees = Int(self.consultingFeeTextField.text!.doubleValue)
        var isValid = false
        var message = ""
        var minPrice = Double(10)
        if self.stripe_currency.contains(where: {$0.key == selectedCurrency.currencyCode}){
            let val = self.stripe_currency.filter { (key, value) -> Bool in
                return key == selectedCurrency.currencyCode
            }
            print("valval: \(val)")
            minPrice = (val.first?.value ?? 0.0)
        }
        if self.calenderData.bookingType == "" {
            message = (getLanguage["choose_booking_basis"] ?? "choose_booking_basis")
        }
        else if self.calenderData.consultFees == 0 {
            message = (getLanguage["enter_the_consulting_fee"] ?? "enter_the_consulting_fee")
        }
        else if Double(self.calenderData.consultFees ?? 0) < minPrice {
            message = (getLanguage["enter_valid_consulting_fee"] ?? "enter_valid_consulting_fee")
        }
        else if self.calenderData.consultTime == "" || self.calenderData.consultTime == "0" {
            message = (getLanguage["enter_the_consulting_time"] ?? "enter_the_consulting_time")
        }
        else if self.calenderData.holiday.count == 7 {
            message = (getLanguage["all_days_should_not_holiday"] ?? "all_days_should_not_holiday")
        }
        else if self.calenderData.policyId == "" {
            message = (getLanguage["choose_policy"] ?? "choose_policy")
        }
        else {
            if self.calenderData.monday.count > 0 {
                for val in self.calenderData.monday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        MondayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        MondayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        MondayIsValid = false
                        break
                    }
                    else {
                        MondayIsValid = true
                    }
                }
            }else{
                MondayIsValid = true
            }
            if self.calenderData.tuesday.count > 0 {
                for val in self.calenderData.tuesday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        TuesdayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        TuesdayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        TuesdayIsValid = false
                        break
                    }
                    else {
                        TuesdayIsValid = true
                    }
                }
            }else{
                TuesdayIsValid = true
            }
            if self.calenderData.wednesday.count > 0 {
                for val in self.calenderData.wednesday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        WednesdayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        WednesdayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        WednesdayIsValid = false
                        break
                    }
                    else {
                        WednesdayIsValid = true
                    }
                }
            }else{
                WednesdayIsValid = true
            }
            if self.calenderData.thursday.count > 0 {
                for val in self.calenderData.thursday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        ThursdayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        ThursdayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        ThursdayIsValid = false
                        break
                    }
                    else {
                        ThursdayIsValid = true
                    }
                }
            }else{
                ThursdayIsValid = true
            }
            if self.calenderData.friday.count > 0 {
                for val in self.calenderData.friday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        FridayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        FridayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        FridayIsValid = false
                        break
                    }
                    else {
                        FridayIsValid = true
                    }
                }
            }else{
                FridayIsValid = true
            }
            if self.calenderData.saturday.count > 0 {
                for val in self.calenderData.saturday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        SaturdayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        SaturdayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        SaturdayIsValid = false
                        break
                    }
                    else {
                        SaturdayIsValid = true
                    }
                }
            }else{
                SaturdayIsValid = true
            }
            if self.calenderData.sunday.count > 0 {
                for val in self.calenderData.sunday {
                    if val.slotFromTime == "" {
                        message = getLanguage["choose_start_time_in_slot"] ?? "choose_start_time_in_slot"
                        SundayIsValid = false
                        break
                    }
                    else if val.slotToTime == "" {
                        message = getLanguage["choose_end_time_in_slot"] ?? "choose_end_time_in_slot"
                        SundayIsValid = false
                        break
                    }
                    else if val.type == "" {
                        message = getLanguage["choose_type_in_slot"] ?? "choose_type_in_slot"
                        SundayIsValid = false
                        break
                    }
                    else {
                        SundayIsValid = true
                    }
                }
            }else{
                SundayIsValid = true
            }
        }
        if self.calenderData.monday.count == 0 && self.calenderData.tuesday.count == 0 && self.calenderData.wednesday.count == 0 && self.calenderData.thursday.count == 0 && self.calenderData.friday.count == 0 && self.calenderData.saturday.count == 0 && self.calenderData.sunday.count == 0 {
            message = (getLanguage["choose_slot"] ?? "choose_slot")
        }
        
        if MondayIsValid && TuesdayIsValid && WednesdayIsValid && ThursdayIsValid && FridayIsValid && SaturdayIsValid && SundayIsValid {
            if self.calenderData.monday.count == 0 && self.calenderData.tuesday.count == 0 && self.calenderData.wednesday.count == 0 && self.calenderData.thursday.count == 0 && self.calenderData.friday.count == 0 && self.calenderData.saturday.count == 0 && self.calenderData.sunday.count == 0 {
                message = (getLanguage["choose_slot"] ?? "choose_slot")
                isValid = false
            }else{
                isValid = true
            }
        }else{
            isValid = false
        }
        
        if isValid {
            self.dayOffAct()
        }
        else {
            let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    
}
extension ActivateCalendarViewController: UITableViewDelegate, UITableViewDataSource, slotDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // return self.calenderData.slots.count
        if(tableView == mondaytableview)
        {
            return self.calenderData.monday.count
        }
        else if(tableView == tuesdaytableview)
        {
            return self.calenderData.tuesday.count
        }
        else if(tableView == wednesdaytableview)
        {
            return self.calenderData.wednesday.count
        }
        else if(tableView == thursdaytableview){
            return self.calenderData.thursday.count
        }
        else if(tableView == fridaytableView){
            return self.calenderData.friday.count
        }
        else if(tableView == saturdaytableView){
            return self.calenderData.saturday.count
        }
        else if(tableView == sundaytableView){
            return self.calenderData.sunday.count
        }
        
        return 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var customcell = UITableViewCell()
        if tableView == self.mondaytableview{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.slotArray = self.calenderData.monday ?? [SlotModel]()
            cell.tag = 0
            cell.loadData(self.calenderData.monday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct0(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct0(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct0(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct0(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == tuesdaytableview{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 1
            cell.slotArray1 = self.calenderData.tuesday ?? [SlotModel]()
            cell.loadData(self.calenderData.tuesday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct1(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct1(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct1(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct1(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct1(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == self.wednesdaytableview{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 2
            cell.slotArray2 = self.calenderData.wednesday ?? [SlotModel]()
            cell.loadData(self.calenderData.wednesday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct2(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct2(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct2(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct2(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct2(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == self.thursdaytableview
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 3
            cell.slotArray3 = self.calenderData.thursday ?? [SlotModel]()
            cell.loadData(self.calenderData.thursday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct3(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct3(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct3(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct3(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct3(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == self.fridaytableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 4
            cell.slotArray4 = self.calenderData.friday ?? [SlotModel]()
            cell.loadData(self.calenderData.friday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct4(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct4(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct4(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct4(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct4(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == self.saturdaytableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 5
            cell.slotArray5 = self.calenderData.saturday ?? [SlotModel]()
            cell.loadData(self.calenderData.saturday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct5(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct5(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct5(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct5(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct5(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        else if tableView == self.sundaytableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SlotTableViewCell") as! SlotTableViewCell
            cell.delegate = self
            cell.tag = 6
            cell.slotArray6 = self.calenderData.sunday ?? [SlotModel]()
            cell.loadData(self.calenderData.sunday[indexPath.row], index: indexPath.row)
            cell.closeButton.tag = indexPath.row
            cell.closeButton.addTarget(self, action: #selector(self.cancelAct6(_:)), for: .touchUpInside)
            cell.videoTitleButton.tag = indexPath.row
            cell.videoOptionButton.tag = indexPath.row
            cell.directOptionButton.tag = indexPath.row
            cell.directTitleButton.tag = indexPath.row
            cell.videoTitleButton.addTarget(self, action: #selector(self.videoButtonAct6(_:)), for: .touchUpInside)
            cell.videoOptionButton.addTarget(self, action: #selector(self.videoButtonAct6(_:)), for: .touchUpInside)
            cell.directOptionButton.addTarget(self, action: #selector(self.directButtonAct6(_:)), for: .touchUpInside)
            cell.directTitleButton.addTarget(self, action: #selector(self.directButtonAct6(_:)), for: .touchUpInside)
            // Hide Cancel option for first slot
            if indexPath.row == 0 {
                cell.closeButton.isHidden = true
            }
            else {
                cell.closeButton.isHidden = false
            }
            customcell = cell
        }
        return customcell
    }
    @objc func videoButtonAct0(_ sender: UIButton) {
        if self.calenderData.monday.count > sender.tag {
            self.calenderData.monday[sender.tag].type = "videovisit"
        }
        self.mondaytableview.reloadData()
        
    }
    @objc func directButtonAct0(_ sender: UIButton) {
        if self.calenderData.monday.count > sender.tag {
            self.calenderData.monday[sender.tag].type = "directvisit"
        }
        self.mondaytableview.reloadData()
        
    }
    
    @objc func videoButtonAct1(_ sender: UIButton) {
        if self.calenderData.tuesday.count > sender.tag {
            self.calenderData.tuesday[sender.tag].type = "videovisit"
        }
        self.tuesdaytableview.reloadData()
        
        
    }
    @objc func directButtonAct1(_ sender: UIButton) {
        if self.calenderData.tuesday.count > sender.tag {
            self.calenderData.tuesday[sender.tag].type = "directvisit"
        }
        self.tuesdaytableview.reloadData()
        
    }
    
    @objc func videoButtonAct2(_ sender: UIButton) {
        if self.calenderData.wednesday.count > sender.tag {
            self.calenderData.wednesday[sender.tag].type = "videovisit"
        }
        self.wednesdaytableview.reloadData()
        
    }
    @objc func directButtonAct2(_ sender: UIButton) {
        if self.calenderData.wednesday.count > sender.tag {
            self.calenderData.wednesday[sender.tag].type = "directvisit"
        }
        self.wednesdaytableview.reloadData()
        
    }
    
    @objc func videoButtonAct3(_ sender: UIButton) {
        if self.calenderData.thursday.count > sender.tag {
            self.calenderData.thursday[sender.tag].type = "videovisit"
        }
        self.thursdaytableview.reloadData()
        
    }
    @objc func directButtonAct3(_ sender: UIButton) {
        if self.calenderData.thursday.count > sender.tag {
            self.calenderData.thursday[sender.tag].type = "directvisit"
        }
        self.thursdaytableview.reloadData()
        
    }
    
    @objc func videoButtonAct4(_ sender: UIButton) {
        if self.calenderData.friday.count > sender.tag {
            self.calenderData.friday[sender.tag].type = "videovisit"
        }
        self.fridaytableView.reloadData()
        
    }
    @objc func directButtonAct4(_ sender: UIButton) {
        if self.calenderData.friday.count > sender.tag {
            self.calenderData.friday[sender.tag].type = "directvisit"
        }
        self.fridaytableView.reloadData()
        
    }
    
    @objc func videoButtonAct5(_ sender: UIButton) {
        if self.calenderData.saturday.count > sender.tag {
            self.calenderData.saturday[sender.tag].type = "videovisit"
        }
        self.saturdaytableView.reloadData()
        
    }
    @objc func directButtonAct5(_ sender: UIButton) {
        if self.calenderData.saturday.count > sender.tag {
            self.calenderData.saturday[sender.tag].type = "directvisit"
        }
        self.saturdaytableView.reloadData()
        
    }
    
    @objc func videoButtonAct6(_ sender: UIButton) {
        if self.calenderData.sunday.count > sender.tag {
            self.calenderData.sunday[sender.tag].type = "videovisit"
        }
        self.sundaytableView.reloadData()
        
    }
    @objc func directButtonAct6(_ sender: UIButton) {
        if self.calenderData.sunday.count > sender.tag {
            self.calenderData.sunday[sender.tag].type = "directvisit"
        }
        self.sundaytableView.reloadData()
        
    }
    @objc func cancelAct(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.monday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.monday.remove(at: sender.tag)
                self.mondaytableview.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "mon"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct1(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.tuesday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.tuesday.remove(at: sender.tag)
                self.tuesdaytableview.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "tue"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct2(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.wednesday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.wednesday.remove(at: sender.tag)
                self.wednesdaytableview.reloadData()
                print("1")
                DispatchQueue.main.async {
                    self.days = "wed"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct3(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.thursday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.thursday.remove(at: sender.tag)
                self.thursdaytableview.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "thu"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct4(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.friday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.friday.remove(at: sender.tag)
                self.fridaytableView.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "fri"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct5(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.saturday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.saturday.remove(at: sender.tag)
                self.saturdaytableView.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "sat"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    
    @objc func cancelAct6(_ sender: UIButton) {
        let alert = UIAlertController(title: nil, message: (getLanguage["delete_slot_alert"] ?? "delete_slot_alert"), preferredStyle: .alert)
        if self.calenderData.sunday.count > sender.tag {
            alert.addAction(UIAlertAction(title: (getLanguage["OK"] ?? "OK").capitalized, style: .default, handler: { (UIAlertAction) in
                self.calenderData.sunday.remove(at: sender.tag)
                self.sundaytableView.reloadData()
                
                DispatchQueue.main.async {
                    self.days = "sun"
                    self.updateViewConstraints()
                }
            }))
            alert.addAction(UIAlertAction(title: (getLanguage["cancel"] ?? "cancel"), style: .cancel, handler: nil))
            self.navigationController?.present(alert, animated: true, completion: nil)
        }
    }
    func slotTimerAct(_ isFromTime: Bool, index: Int, time: String,day:String) {
        if(day == "monday")
        {
            if self.calenderData.monday.count > index {
                if isFromTime {
                    self.calenderData.monday[index].slotFromTime = time
                }
                else {
                    self.calenderData.monday[index].slotToTime = time
                }
                self.calenderData.monday[index].day = "monday"
            }
        }
        else if(day == "tuesday")
        {
            if self.calenderData.tuesday.count > index {
                if isFromTime {
                    self.calenderData.tuesday[index].slotFromTime = time
                }
                else {
                    self.calenderData.tuesday[index].slotToTime = time
                }
                self.calenderData.tuesday[index].day = "tuesday"
            }
            
        }
        else if(day == "wednesday")
        {
            if self.calenderData.wednesday.count > index {
                if isFromTime {
                    self.calenderData.wednesday[index].slotFromTime = time
                }
                else {
                    self.calenderData.wednesday[index].slotToTime = time
                }
                self.calenderData.wednesday[index].day = "wednesday"
            }
            
        }
        else if(day == "thursday")
        {
            if self.calenderData.thursday.count > index {
                if isFromTime {
                    self.calenderData.thursday[index].slotFromTime = time
                }
                else {
                    self.calenderData.thursday[index].slotToTime = time
                }
                self.calenderData.thursday[index].day = "thursday"
            }
            
        }
        else if(day == "friday")
        {
            if self.calenderData.friday.count > index {
                if isFromTime {
                    self.calenderData.friday[index].slotFromTime = time
                }
                else {
                    self.calenderData.friday[index].slotToTime = time
                }
                self.calenderData.friday[index].day = "friday"
            }
        }
        else if(day == "saturday")
        {
            if self.calenderData.saturday.count > index {
                if isFromTime {
                    self.calenderData.saturday[index].slotFromTime = time
                }
                else {
                    self.calenderData.saturday[index].slotToTime = time
                }
                self.calenderData.saturday[index].day = "saturday"
            }
        }
        else if(day == "sunday")
        {
            if self.calenderData.sunday.count > index {
                if isFromTime {
                    self.calenderData.sunday[index].slotFromTime = time
                }
                else {
                    self.calenderData.sunday[index].slotToTime = time
                }
                self.calenderData.sunday[index].day = "sunday"
            }
            
        }
        
    }
    func showError(_ isFromTime: Bool) {
        self.view.makeToast(getLanguage["invalid_time"] ?? "")
    }
}
//extension ActivateCalendarViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return self.holidayArray.count
//    }
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HolidayCollectionViewCell", for: indexPath) as! HolidayCollectionViewCell
//        cell.holidayLabel.text = holidayArray[indexPath.row][0]
//        cell.holidayLabel.backgroundColor = UIColor(named: "appbg")
//        cell.holidayLabel.textColor = UIColor(named: "TitleColor")
//        if (calenderData.holiday.count) > 0 {
//            if self.calenderData.holiday.contains(where: {$0 == holidayArray[indexPath.row][1]}) {
//                cell.holidayLabel.backgroundColor = UIColor(named: "AppColor")
//                cell.holidayLabel.textColor = UIColor(named: "White")
//            }
//        }
//        return cell
//    }
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        return CGSize(width: (self.holidayCollectionView.frame.height - 10), height: (self.holidayCollectionView.frame.height - 10))
//    }
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        if self.calenderData.holiday.contains(where: {$0 == holidayArray[indexPath.row][1]}) {
//            self.calenderData.holiday.removeAll(where: {$0 == holidayArray[indexPath.row][1]})
//        }
//        else {
//            self.calenderData.holiday.append(self.holidayArray[indexPath.row][1])
//        }
//       // self.holidayCollectionView.reloadData()
//    }
//
//}
extension ActivateCalendarViewController: cancellationPolicyDelegate, UITextFieldDelegate {
    
    func selectCancellationPolicy(_ selectedID: String, policyName: String) {
        self.calenderData.policyId = selectedID
        self.calenderData.policyName = policyName
        self.cancellationTextField.text = policyName
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.text = ""
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField == consultTimeTextField && textField.text == "" {
            self.consultTimeTextField.text = "\(self.pickerArray[0]) Mins"
            self.calenderData.consultTime = "\(self.pickerArray[0])"
        }
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == consultingFeeTextField {
            let amountString: NSString = textField.text! as NSString
            let newString: NSString = amountString.replacingCharacters(in: range, with: string) as NSString
            let regex = "\\d{0,6}(\\.\\d{0,2})?"
            
            let predicate = NSPredicate(format: "SELF MATCHES %@", regex)
            let allowedCharacters = CharacterSet(charactersIn:"0123456789")//Here change this characters based on your requirement
            let characterSet = CharacterSet(charactersIn: string)
            
            return predicate.evaluate(with:newString) && allowedCharacters.isSuperset(of: characterSet)
        }
        return true
    }
}
extension ActivateCalendarViewController: UIPickerViewAccessibilityDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return pickerArray.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return "\(pickerArray[row])"
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        self.consultTimeTextField.text = "\(pickerArray[row]) Mins"
        self.calenderData.consultTime = "\(pickerArray[row])"
    }
}

