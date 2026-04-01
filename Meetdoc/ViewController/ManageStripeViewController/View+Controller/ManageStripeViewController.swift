//
//  ManageStripeViewController.swift
//  Meetdoc
//
//  Created by அஜ்மல் on 02/06/23.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit

class ManageStripeViewController: UIViewController {
    
    @IBOutlet weak var stripeDetailLabel: UILabel!
    @IBOutlet weak var privateKeyLabel: UILabel!
    @IBOutlet weak var secretKeyLabel: UILabel!
    @IBOutlet weak var billingDetailLabel: UILabel!
    @IBOutlet weak var addressLineLabel: UILabel!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var stateLabel: UILabel!
    @IBOutlet weak var countryLabel: UILabel!
    @IBOutlet weak var postalCodeLabel: UILabel!
    @IBOutlet weak var privateKeyTextField: UITextField!
    @IBOutlet weak var secretKeyTextField: UITextField!
    @IBOutlet weak var addressLineTextField: UITextField!
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var stateTextField: UITextField!
    @IBOutlet weak var countryTextField: UITextField!
    @IBOutlet weak var postalCodeTextField: UITextField!
    @IBOutlet weak var saveButton: UIButton!
    
    var privateKey = ""
    var secretKey = ""
    var address = ""
    var city = ""
    var state = ""
    var country = ""
    var postalCode = ""
    var viewModel = ProfileViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
            
    }
    
    override func viewWillAppear(_ animated: Bool) {
       self.navigationController?.setNavigationBarHidden(false, animated: true)
        self.configUI()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    
    func configUI() {
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: Utility().language().value(forKey: "manage_stripe") as? String ?? "", fColor: "White", fontName: fontRegular18, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
        self.view.addSubview(indicatorView)
        self.stripeDetailLabel.config(color: UIColor(named: "TitleColor"), font: headerFont, align: .left, text: "stripe_detail")
        self.billingDetailLabel.config(color: UIColor(named: "TitleColor"), font: headerFont, align: .left, text: "billing_detail")
        self.privateKeyLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "private_key")
        self.secretKeyLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "secret_key")
        self.addressLineLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "address_line1")
        self.cityLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "city1")
        self.stateLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "state1")
        self.countryLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "country1")
        self.postalCodeLabel.config(color: UIColor(named: "SubTitleColor"), font: regularFont, align: .left, text: "postal_code1")
        self.privateKeyTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "private_key", Font: regularFont)
        self.secretKeyTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "secret_key", Font: regularFont)
        self.addressLineTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "address_line1", Font: regularFont)
        self.cityTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "city1", Font: regularFont)
        self.stateTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "state1", Font: regularFont)
        self.countryTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "country1", Font: regularFont)
        self.postalCodeTextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "postal_code1", Font: regularFont)
        self.saveButton.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "save")
        self.loadData()
    }
    
    func loadData() {
        if self.privateKey != "" || self.secretKey != "" || self.address != "" || self.city != "" || self.state != "" || self.country != "" || self.postalCode != "" {
            self.privateKeyTextField.text = self.privateKey
            self.secretKeyTextField.text = self.secretKey
            self.addressLineTextField.text = self.address
            self.cityTextField.text = self.city
            self.stateTextField.text = self.state
            self.countryTextField.text = self.country
            self.postalCodeTextField.text = self.postalCode
        }
    }
    
    func saveAct() {
        Utility.shared.startAnimation(viewController: self)
        self.viewModel.saveStripeData(private_key: self.privateKeyTextField.text!, secret_key: self.secretKeyTextField.text!, address: self.addressLineTextField.text!, city: self.cityTextField.text!, state: self.stateTextField.text!, country: self.countryTextField.text!, postal_code: self.postalCodeTextField.text!, onSuccess: { (success) in
            Utility.shared.stopAnimation(viewController: self)
            if success {
                let alert = UIAlertController(title: Utility().language().value(forKey: "alert") as? String, message: Utility().language().value(forKey: (self.viewModel.stripeModel?.message)!) as? String ?? self.viewModel.stripeModel?.message, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: (Utility.shared.language().value(forKey: "OK") as? String ?? "OK"), style: .default, handler: { UIAlertAction in
                    self.navigationController?.popViewController(animated: true)
                }))
                self.present(alert, animated: true)
            } else {
                let alert = UIAlertController(title: Utility().language().value(forKey: "alert") as? String, message: self.viewModel.stripeModel?.message, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: (Utility.shared.language().value(forKey: "OK") as? String ?? "OK"), style: .default, handler: { UIAlertAction in
                }))
                self.present(alert, animated: true)
            }
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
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
    
    @IBAction func saveButtonAct(_ sender: UIButton) {
        var message = ""
        if self.privateKeyTextField.text == "" && self.secretKeyTextField.text == "" && self.addressLineTextField.text == "" && self.cityTextField.text == "" && self.stateTextField.text == "" && self.countryTextField.text == "" && self.postalCodeTextField.text == "" {
            message = "Kindly_enter_details"
        } else if self.privateKeyTextField.text == "" {
            message = "Kindly_enter_private_key"
        } else if self.secretKeyTextField.text == "" {
            message = "Kindly_enter_secret_key"
        } else if self.addressLineTextField.text == "" {
            message = "Kindly_enter_address"
        } else if self.cityTextField.text == "" {
            message = "Kindly_enter_city"
        } else if self.stateTextField.text == "" {
            message = "Kindly_enter_state"
        } else if self.countryTextField.text == "" {
            message = "Kindly_enter_country"
        } else if self.postalCodeTextField.text == "" {
            message = "Kindly_enter_postal_code"
        } else {
            self.saveAct()
        }
        if message != "" {
            let alert = UIAlertController(title: Utility().language().value(forKey: "alert") as? String, message: Utility().language().value(forKey: message) as? String, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: (Utility.shared.language().value(forKey: "OK") as? String ?? "OK"), style: .default, handler: { UIAlertAction in
            }))
            self.present(alert, animated: true)
        }
    }
}
