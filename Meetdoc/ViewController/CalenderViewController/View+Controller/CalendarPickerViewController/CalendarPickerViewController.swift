//
//  DatePickerViewController.swift
//  Meetdoc
//
//  Created by Hitasoft on 26/02/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
import GoogleMobileAds

protocol calendarPickerDelegate {
    func datePickerAct(_ startDate: Date, _ endDate: Date)
}
class CalendarPickerViewController: UIViewController {

    @IBOutlet weak var bannerView: GADBannerView!
    @IBOutlet weak var pickerView: UIStackView!
    @IBOutlet weak var hideView: UIView!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var monthYearLabel: UILabel!
    @IBOutlet weak var nextButton: UIButton!
    @IBOutlet weak var previousButton: UIButton!
    @IBOutlet weak var dividerView: UIView!
    @IBOutlet var weekDayCollectionLabel: [UILabel]!

    var delegate: calendarPickerDelegate?
    
    @IBOutlet weak var calendarButton: UIButton!
    @IBOutlet weak var calendarDescLabel: UILabel!
    @IBOutlet weak var calendarImageView: UIImageView!
    @IBOutlet weak var calendarStackView: UIStackView!
    
    var isFromTab = true
    var viewModel = CalendarViewModel()
    
    // isFormBooking == 3
    var type = ""
    var currentIndex = 0
    var selectedDate = [Int]()
//    var solts = [SlotModel]()
    var monday = [SlotModel]()
    var tuesday = [SlotModel]()
    var wednesday = [SlotModel]()
    var thursday = [SlotModel]()
    var friday = [SlotModel]()
    var saturday = [SlotModel]()
    var sunday = [SlotModel]()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
        Utility.shared.startAnimation(viewController: self)
        self.configUI()
        // Do any additional setup after loading the view.
    }
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: self)
    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)
        self.navigationItem.rightBarButtonItems = nil
        if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
        self.nextButton.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
        self.previousButton.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
         }
        self.loadCalendarData()
    }
    func configUI() {
        if IS_GOOGLE_ADSENSE {
            self.bannerView.isHidden = false
        } else {
            self.bannerView.isHidden = true
        }
        self.setNavigationBarItems()
        self.hideView.isHidden = true
//        self.saveButton.config(color: UIColor(named: "White") ?? .white, font: regularFont, align: .center, title: "activate_callendar")
         self.saveButton.cornerViewRadius()
         self.saveButton.elevationEffect1()
         
        self.previousButton.imageView?.tintColor = UIColor(named: "SubTitleColor") ?? .white
        self.nextButton.imageView?.tintColor = UIColor(named: "SubTitleColor") ?? .white
        self.monthYearLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .center, text: "")
        for lbl in weekDayCollectionLabel {
            lbl.config(color: UIColor(named: "fifth_text") ?? .white, font: fontRegular12, align: .center, text: "")
            if DatePickerData.shared.DayArray.count > lbl.tag {
                lbl.text = DatePickerData.shared.DayArray[lbl.tag]
            }
        }

        self.calendarDescLabel.config(color: UIColor(named: "TitleColor"), font: fontRegular16, align: .center, text: "onetime_des")
        self.calendarButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "activate_callendar")
        self.calendarButton.cornerMiniumRadius()
        self.calendarButton.backgroundColor = UIColor(named: "AppColor")
        self.collectionView.register(UINib(nibName: "DatePickerCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "DatePickerCollectionViewCell")
        
        self.saveButton.isHidden = false
        // Hidden date View
        self.calendarStackView.isHidden = true
        self.pickerView.isHidden = true
        self.saveButton.isHidden = true
        self.loadPayoutUI()
        self.collectionView.isScrollEnabled = true
//        self.loadAddOns()
    }
    func loadData() {
        
        SettingViewModel().getAdminData(user_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), onSuccess: { (success) in
            self.loadPayoutUI()
            Utility.shared.stopAnimation(viewController: self)
        }) { (failure) in
            self.loadPayoutUI()
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    func loadPayoutUI() {
        if !isCalendar {
            self.calendarStackView.isHidden = false
            self.pickerView.isHidden = true
            self.saveButton.isHidden = true
        }
        else {
            self.calendarStackView.isHidden = true
            self.pickerView.isHidden = false
            self.saveButton.isHidden = false
        }
        self.setNavigationBarItems()
        if !isPayout {
            self.calendarStackView.isHidden = false
            self.pickerView.isHidden = true
            self.saveButton.isHidden = true
            self.calendarDescLabel.config(color: UIColor(named: "TitleColor"), font: fontRegular16, align: .center, text: "create_your_payout")
            self.calendarButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "continue")
        }
        else {
            self.calendarDescLabel.config(color: UIColor(named: "TitleColor"), font: fontRegular16, align: .center, text: "onetime_des")
            self.calendarButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "activate_callendar")
        }
    }
    func loadCalendarData() {
            self.viewModel.getCalenderData(user_id: "\(UserDefaultModule().getCurrentUserID() as String? ?? "")", onSuccess: { (success) in
                Utility().stopAnimation(viewController: self)
                if (self.viewModel.activateCalendwdarModel?.status ?? false) {
                    if self.viewModel.activateCalendwdarModel?.result != nil {
                        self.monday = self.viewModel.activateCalendwdarModel?.result.monday ?? [SlotModel]()
                        self.tuesday = self.viewModel.activateCalendwdarModel?.result.tuesday ?? [SlotModel]()
                        self.wednesday = self.viewModel.activateCalendwdarModel?.result.wednesday ?? [SlotModel]()
                        self.thursday = self.viewModel.activateCalendwdarModel?.result.thursday ?? [SlotModel]()
                        self.friday = self.viewModel.activateCalendwdarModel?.result.friday ?? [SlotModel]()
                        self.saturday = self.viewModel.activateCalendwdarModel?.result.saturday ?? [SlotModel]()
                        self.sunday = self.viewModel.activateCalendwdarModel?.result.sunday ?? [SlotModel]()
                    }
                    self.loadPayoutUI()
                }
                self.loadData()
                self.selectedDate.removeAll()
                self.loadMonthData(IndexPath(item: 0, section: 0))
                self.collectionView.reloadData()
            }) { (failure) in
                Utility().stopAnimation(viewController: self)
            }
        }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            if isLeft == 0 {
                self.calendarStackView.isHidden = false
                self.pickerView.isHidden = true
                self.saveButton.isHidden = true
                self.navigationItem.leftBarButtonItems = nil
                self.navigationItem.rightBarButtonItems = nil
            }
        }
    }
    @IBAction func clearButtonAct(_ sender: UIButton) {

    }
    @objc func backButtonAct(_ sender: UIButton) {
        self.calendarStackView.isHidden = false
        self.pickerView.isHidden = true
        self.saveButton.isHidden = true
        self.parent?.navigationItem.leftBarButtonItems = nil
        self.parent?.navigationItem.rightBarButtonItems = nil
    }
    func setNavigationBarItems() {
        let barButton = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        barButton.addTarget(self, action: #selector(backButtonAct(_:)), for: .touchUpInside)
        barButton.imageEdgeInsets = UIEdgeInsets(top: 4, left: 3, bottom: 4, right: 3)
        barButton.setImage(UIImage(named: "left_arrow"), for: .normal)
        barButton.tintColor = UIColor(named: "White")
        if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
            barButton.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
        }
        let barButton1 = UIButton(frame: CGRect(x: 15, y: 0, width: 200, height: 30))
        barButton1.titleEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        barButton1.titleLabel?.lineBreakMode = .byWordWrapping
        barButton1.titleLabel?.font = fontRegular18 ?? UIFont.systemFont(ofSize: 14)
        barButton1.contentHorizontalAlignment = .leading
        barButton1.setTitleColor(UIColor(named: "White") ?? .white, for: .normal)
        barButton1.setTitle((getLanguage["booking_calendar"] ?? "booking_calendar"), for: .normal)
        if self.tabBarController?.selectedIndex == 1 {
            self.parent?.navigationItem.leftBarButtonItems = [ UIBarButtonItem(customView: barButton1)]
            self.parent?.navigationItem.rightBarButtonItems = nil
            if !self.pickerView.isHidden {
                let barButton2 = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
                barButton2.addTarget(self, action: #selector(self.settingButtonAct), for: .touchUpInside)
                barButton2.imageEdgeInsets = UIEdgeInsets(top: 3, left: 3, bottom: 3, right: 3)
                barButton2.setImage(UIImage(named: "settings_icon-1"), for: .normal)
                barButton2.tintColor = UIColor(named: "White")
                if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
                    barButton2.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
                }
                self.parent?.navigationItem.rightBarButtonItems = [UIBarButtonItem(customView: barButton2)]
            }
        }
    }
    
    @objc func settingButtonAct() {
        let pageObj = ActivateCalendarViewController()          //MARK: ActivateCalendar Page
        pageObj.isFromEdit = false
        var calenderData = ActivateCalendarResultModel()
        print("Count12:  \(calenderData.monday.count)")
        print("Count13:  \(calenderData.tuesday.count)")
        print("Count14:  \(calenderData.wednesday.count)")
        print("Count15:  \(calenderData.thursday.count)")
        print("Count16:  \(calenderData.friday.count)")
        print("Count17:  \(calenderData.saturday.count)")
        print("Count18:  \(calenderData.sunday.count)")
        calenderData = self.viewModel.activateCalendwdarModel?.result ?? ActivateCalendarResultModel()
//        print(ActivateCalendarResultModel().slots.count)
        calenderData.dayoff = false
        calenderData.offdate = [Int]()
        calenderData.monday = self.monday
        calenderData.tuesday = self.tuesday
        calenderData.wednesday = self.wednesday
        calenderData.thursday = self.thursday
        calenderData.friday = self.friday
        calenderData.saturday = self.saturday
        calenderData.sunday = self.sunday
      //  calenderData.slots = self.solts
        pageObj.calenderData = calenderData
        print("Count12:  \(pageObj.calenderData.monday.count)")
        print("Count13:  \(pageObj.calenderData.tuesday.count)")
        print("Count14:  \(pageObj.calenderData.wednesday.count)")
        print("Count15:  \(pageObj.calenderData.thursday.count)")
        print("Count16:  \(pageObj.calenderData.friday.count)")
        print("Count17:  \(pageObj.calenderData.saturday.count)")
        print("Count18:  \(pageObj.calenderData.sunday.count)")
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    @IBAction func activateCalenddarButtonAct(_ sender: UIButton) {
        if !isPayout {
//            let pageObj = StripeViewController()
            let pageObj = StripeWebViewController()
            self.navigationController?.pushViewController(pageObj, animated: true)
        }
        else {
            let pageObj = ActivateCalendarViewController()      //MARK: ActivateCalendar Page
            pageObj.isFromEdit = false
            var calenderData = ActivateCalendarResultModel()
            calenderData = self.viewModel.activateCalendwdarModel?.result ?? ActivateCalendarResultModel()
            calenderData.dayoff = false
            calenderData.offdate = [Int]()
            calenderData.monday = self.monday
            calenderData.tuesday = self.tuesday
            calenderData.wednesday = self.wednesday
            calenderData.thursday = self.thursday
            calenderData.friday = self.friday
            calenderData.saturday = self.saturday
            calenderData.sunday = self.sunday
         //   calenderData.slots = self.solts
            pageObj.calenderData = calenderData
            self.navigationController?.pushViewController(pageObj, animated: true)
//            self.calendarStackView.isHidden = true
//            self.parent?.navigationItem.leftBarButtonItems = nil
//            self.parent?.navigationItem.rightBarButtonItems = nil
//            self.pickerView.isHidden = false
//            if isCalendar {
//                self.saveButton.isHidden = false
//            }
        }
        self.setNavigationBarItems()
    }
    
    @IBAction func saveButtonAct(_ sender: UIButton) {
        if self.selectedDate.count > 0 {
            let pageObj = ActivateCalendarViewController()              //MARK: ActivateCalendar Page
            pageObj.bookedDateArray = self.viewModel.activateCalendwdarModel?.result.booked_dates ?? [Int]()
            pageObj.isFromEdit = true
            var calenderData = ActivateCalendarResultModel()
            calenderData = self.viewModel.activateCalendwdarModel?.result ?? ActivateCalendarResultModel()
            calenderData.dayoff = true
            calenderData.bookingType = ""
            calenderData.consultFees = 0
            calenderData.consultTime = ""
            calenderData.holiday = [String]()
            calenderData.policyId = ""
            calenderData.monday = [SlotModel]()
            calenderData.tuesday = [SlotModel]()
            calenderData.wednesday = [SlotModel]()
            calenderData.thursday = [SlotModel]()
            calenderData.friday = [SlotModel]()
            calenderData.saturday = [SlotModel]()
            calenderData.friday = [SlotModel]()
            calenderData.sunday = [SlotModel]()
//            calenderData.slots = [SlotModel]()
            calenderData.policyName = ""
            pageObj.selectedOffDate = self.selectedDate
            pageObj.calenderData = calenderData
            self.navigationController?.pushViewController(pageObj, animated: true)
        }
        else {
            self.view.makeToast(getLanguage["select dates"] ?? "select dates")
        }
        
    }
    @IBAction func nextButtonAct(_ sender: UIButton) {
        if DatePickerData.shared.months.count > (currentIndex+1) && (currentIndex+1) < DatePickerData.shared.initialNumberOfMonths {
            self.currentIndex = (currentIndex+1)
            self.collectionView.layoutIfNeeded()
            self.collectionView.scrollToItem(at: IndexPath(item: self.currentIndex, section: 0), at: .right, animated: true)
            self.loadMonthData(IndexPath(item: self.currentIndex, section: 0))
        }
    }
    @IBAction func previousButtonAct(_ sender: UIButton) {
        if DatePickerData.shared.months.count > (currentIndex-1) && (currentIndex-1) >= 0{
            self.currentIndex = (currentIndex-1)
            self.collectionView.scrollToItem(at: IndexPath(item: self.currentIndex, section: 0), at: .left, animated: true)
            self.loadMonthData(IndexPath(item: self.currentIndex, section: 0))

        }
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension CalendarPickerViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, updateSelectedDateDelegate {
    

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return DatePickerData.shared.months.count
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.collectionView.frame.width, height: self.collectionView.frame.height)
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DatePickerCollectionViewCell", for: indexPath) as! DatePickerCollectionViewCell
        cell.delegate = self
        if self.viewModel.activateCalendwdarModel?.result != nil {
            cell.holidayArray = self.viewModel.activateCalendwdarModel?.result.holiday ?? [String]()
        }

        cell.days = DatePickerData.shared.days
        cell.offDates = self.selectedDate
        cell.loadCalendarData(indexPath.row, calenderData: self.viewModel.activateCalendwdarModel?.result)
        return cell
    }
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        for cell in self.collectionView.visibleCells {
            if let indexPath = self.collectionView.indexPath(for: cell) {
                self.currentIndex = indexPath.row
                self.loadMonthData(indexPath)
            }
        }
    }
    func loadMonthData(_ indexPath: IndexPath) {
        if DatePickerData.shared.months.count > indexPath.row && indexPath.row >= 0{
            let selectedMonth = DatePickerData.shared.months[indexPath.row]
            let year = DatePickerData.shared.calendar.component(.year, from: selectedMonth)
            let month = DatePickerData.shared.calendar.component(.month, from: selectedMonth)
            self.monthYearLabel.text = "\(DatePickerData.shared.dateFormatter.monthSymbols[month - 1]) \(year)"
        }
    }
    func selectedDate(_ calenderData: [Int]) {
        self.selectedDate = calenderData
    }
    func selectedBookingDate(_ selectedDate: Int, isSelect: Bool) {
    }
}
/*
 extension CalendarPickerViewController: GADBannerViewDelegate {
     func loadAddOns() {
         bannerView.isHidden = true
         if IS_GOOGLE_ADSENSE {
             bannerView.isHidden = false
             bannerView.adUnitID = BANNNER_ID
             bannerView.rootViewController = self
             bannerView.load(GADRequest())
         }
     }
     /// Tells the delegate an ad request loaded an ad.
     func adViewDidReceiveAd(_ bannerView: GADBannerView) {
         print("adViewDidReceiveAd")
         bannerView.isHidden = false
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
