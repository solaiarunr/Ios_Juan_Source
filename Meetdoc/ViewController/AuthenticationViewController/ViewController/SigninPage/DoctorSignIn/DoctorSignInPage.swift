//
//  DoctorSignInPage.swift
//  Meetdoc
//
//  Created by Arun Andiselvam on 21/09/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
import ValidationComponents
import AuthenticationServices
import FirebaseAuthUI
import FirebasePhoneAuthUI
import PhoneNumberKit


class DoctorSignInPage: UIViewController,UITextFieldDelegate {
  
  @IBOutlet weak var forgotPasswordButton: UIButton!
  @IBOutlet weak var backBtn: UIButton!
  @IBOutlet weak var titleLabel: UILabel!
  @IBOutlet weak var signInLbl: UILabel!
  @IBOutlet weak var emailTxt: UITextField!
  @IBOutlet weak var passwordTxt: UITextField!
  @IBOutlet weak var signBtn: UIButton!
  @IBOutlet weak var dontAccLabel: UILabel!
  @IBOutlet weak var signUpBtn: UIButton!
  
  @IBOutlet weak var mobileLoginButton: UIButton!
  
  var userDetailDict = NSMutableDictionary()
  var predicate = EmailValidationPredicate()
  let child = SpinnerViewController()
  var delegate = UIApplication.shared.delegate as! AppDelegate
  var viewModel = AuthenticationViewModel()
  var isFromUserSignin = false
  
  // FUIMobileNumber Login
  let authUI = FUIAuth.defaultAuthUI()

  override func viewDidLoad() {
      super.viewDidLoad()
      self.configUI()
  }
  override func viewWillAppear(_ animated: Bool) {
      self.navigationController?.setNavigationBarHidden(true, animated: false)
      
  }
  func configUI() {
      if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
          backBtn.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
      }
      self.mobileLoginButton.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .center, title: "login_with_mobile")
      self.titleLabel.config(color: UIColor(named: "TitleColor"), font: titleFont, align: .left, text: "welcome_doctor")
      titleLabel.text = self.titleLabel.text?.replacingOccurrences(of: " ", with: "\n")
      if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
          self.titleLabel.numberOfLines = 2
      }
      self.signInLbl.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .left, text: "sign_continue")
      self.emailTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "emailaddress", Font: fontRegular16, setBorder: true)
      self.passwordTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "password", Font: fontRegular16, setBorder: true)
      self.forgotPasswordButton.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .right, title: "forgotpasswrd")
      self.signBtn.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "sign_in")
      self.dontAccLabel.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .left, text: "dont' have an account")
      self.signUpBtn.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .left, title: "sign_up")
      self.emailTxt.styleTextField()
      self.passwordTxt.styleTextField()
      // MARK: Addon Mobile Number Login
      self.mobileLoginButton.isHidden = true
      let providers: [FUIAuthProvider] = [
          FUIPhoneAuth(authUI:FUIAuth.defaultAuthUI()!),
      ]
      self.authUI?.providers = providers
      self.authUI?.delegate = self
  }
  func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
      if string.containsEmoji {
          return false
      }
      return true
  }
  func textFieldShouldReturn(_ textField: UITextField) -> Bool
  {
      if self.predicate.evaluate(with: "\(self.emailTxt.text!)"){
          self.view.endEditing(true)
          textField.resignFirstResponder()
          return true
      }else if(self.emailTxt.text == "" && self.passwordTxt.text == ""){
          self.view.endEditing(true)
          return true
      }else{
          textField.resignFirstResponder()
          return true
      }
  }
  
  @IBAction func mobileNumberLoginAct(_ sender: UIButton) {
      let phoneProvider = FUIAuth.defaultAuthUI()?.providers.first as! FUIPhoneAuth
      phoneProvider.signIn(withPresenting: self, phoneNumber: nil)
  }
  
  @IBAction func signInBtnTapped(_ sender: UIButton) {
      if self.emailTxt.text == "" || self.passwordTxt.text == "" || !self.predicate.evaluate(with: "\(self.emailTxt.text!)") {
          let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "fill_fields") as? String ?? "fill_fields"), preferredStyle: .alert)
          let errFillField = Utility().language().value(forKey: "fill_fields") as? String ?? "fill_fields"
          if self.emailTxt.text == "" {
              alert.message = errFillField
          }
          else if !self.predicate.evaluate(with: "\(self.emailTxt.text!)") {
              alert.message = Utility().language().value(forKey: "email_error") as? String ?? "email_error"
          }
          else {
              alert.message = errFillField
          }
          let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
          }
          alert.addAction(action)
          self.present(alert, animated: true, completion: nil)
          
      }
      else if passwordTxt.text?.count ?? 0 < 6 {
          let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "createPasswordDesc") as? String ?? "createPasswordDesc"), preferredStyle: .alert)
          let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
          }
          alert.addAction(action)
          self.present(alert, animated: true, completion: nil)
      }
      else{
          self.createSpinnerView(self.child)
          self.view.endEditing(true)
          self.viewModel.loginData(email: self.emailTxt.text!, password: self.passwordTxt.text!, type: "doctor",onSuccess: { (success) in
              self.removeSpinnerView(self.child)
              if self.viewModel.loginModel?.status ?? false {
                  if self.viewModel.loginModel?.result.type  == "doctor"{
                      if self.viewModel.loginModel?.result.emailVerified  == true{
                          UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                          UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                          Utility.shared.registerPushServices()
                          self.delegate.languageAndCurrency()
                          self.delegate.callinit()
                          self.delegate.setAppLanguage(DoctorTabViewController())
                      }
                      else if self.viewModel.loginModel?.result.emailVerified  == false{
                          UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                          UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                          let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "email_verify") as? String ?? "Please verify your Email address"), preferredStyle: .alert)
                          let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .default) { (UIAlertAction) in
                          }
                          let action1 = UIAlertAction(title: getLanguage["verify_email"] ?? "verify_email", style: .default) { (UIAlertAction) in
                              self.createSpinnerView(self.child)
                              let viewModel = SettingViewModel()
                              Utility.shared.startAnimation(viewController: self)
                              viewModel.EmailVerification(user_id: (self.viewModel.loginModel?.result.userId ?? ""), onSuccess: { (success) in
                                  Utility.shared.stopAnimation(viewController: self)
                                  self.view.makeToast(getLanguage[(viewModel.settingData?.result ?? "")] ?? (viewModel.settingData?.result ?? ""))
                                  print(success)
                                  self.removeSpinnerView(self.child)
                              }) { (failure) in
                                  self.removeSpinnerView(self.child)
                                  Utility.shared.stopAnimation(viewController: self)
                                  print(failure)
                              }
                          }
                          alert.addAction(action)
                          alert.addAction(action1)
                          self.present(alert, animated: true, completion: nil)
                      }
                      else {
                          let message = getLanguage[(self.viewModel.loginModel?.message ?? "")] ?? (self.viewModel.loginModel?.message ?? "")
                          let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                          alertController.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                          self.present(alertController, animated: true, completion: nil)
                      }
                  }
                  else if self.viewModel.loginModel?.result.type  == "user"{
                      let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "email_already") as? String ?? "Enter valid Email"), preferredStyle: .alert)
                      let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
                      }
                      alert.addAction(action)
                      self.present(alert, animated: true, completion: nil)
                  }
              }
              else {
                  let message = getLanguage[(self.viewModel.loginModel?.message ?? "")] ?? (self.viewModel.loginModel?.message ?? "")
                  let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                  alertController.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                  self.present(alertController, animated: true, completion: nil)
              }
          }) { (failure) in
              self.removeSpinnerView(self.child)
          }
      }
  }
  @IBAction func forgotPassBtnTapped(_ sender: UIButton) {
      let pageObj = ForgotPasswordPage()
      pageObj.isFromDoctorSignUp = true
      self.navigationController?.pushViewController(pageObj, animated: true)
  }
  
  @IBAction func showBtnTapped(_ sender: UIButton) {
      self.passwordTxt.isSecureTextEntry = !self.passwordTxt.isSecureTextEntry
      sender.imageView?.tintColor = self.passwordTxt.isSecureTextEntry == true ? UIColor(named: "SubTitleColor") : UIColor(named: "AppColor")
  }
  @IBAction func backBtnTapped(_ sender: UIButton) {
      if isFromUserSignin{
          self.navigationController?.popViewController(animated: true)
      }else{
          self.navigationController?.pushViewController(UserSigninViewController(), animated: false)
      }
  }
  @IBAction func signUpBtnTapped(_ sender: UIButton) {
      let pageObj = DoctorSignUpPage()
      pageObj.modalPresentationStyle = .fullScreen
      self.navigationController?.pushViewController(pageObj, animated: true)
  }
}
extension DoctorSignInPage: FUIAuthDelegate {
  func authUI(_ authUI: FUIAuth, didSignInWith authDataResult: AuthDataResult?, error: Error?) {
      print(error?.localizedDescription ?? "")
      if error == nil {
          print(authDataResult?.user.phoneNumber ?? "")
          let phoneNumberKit = PhoneNumberKit()
          do {
              let phoneNumbers = try phoneNumberKit.parse(authDataResult?.user.phoneNumber ?? "")
              //                 self.phoneNumberTextField.text = "+\(phoneNumbers.countryCode)\(phoneNumbers.nationalNumber)"
              self.createSpinnerView(self.child)
              self.viewModel.MobileLogin(mobilenumber: "\(phoneNumbers.countryCode)\(phoneNumbers.nationalNumber)", type: "doctor") { (success) in
                  self.removeSpinnerView(self.child)
                  if self.viewModel.loginModel?.status ?? false {
                      if self.viewModel.loginModel?.result.type  == "doctor"{
                          if self.viewModel.loginModel?.result.emailVerified  == true{
                              UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                              UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                              Utility.shared.registerPushServices()
                              self.delegate.languageAndCurrency()
                              self.delegate.setAppLanguage(DoctorTabViewController())
                          }
                          else if self.viewModel.loginModel?.result.emailVerified  == false{
                              let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "email_verify") as? String ?? "Please verify your Email address"), preferredStyle: .alert)
                              let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .default) { (UIAlertAction) in
                              }
                              let action1 = UIAlertAction(title: getLanguage["verify_email"] ?? "verify_email", style: .default) { (UIAlertAction) in
                                  self.createSpinnerView(self.child)
                                  let viewModel = SettingViewModel()
                                  Utility.shared.startAnimation(viewController: self)
                                  viewModel.EmailVerification(user_id: (self.viewModel.loginModel?.result.userId ?? ""), onSuccess: { (success) in
                                      Utility.shared.stopAnimation(viewController: self)
                                      self.view.makeToast(getLanguage[(viewModel.settingData?.result ?? "")] ?? (viewModel.settingData?.result ?? ""))
                                      print(success)
                                      self.removeSpinnerView(self.child)
                                  }) { (failure) in
                                      self.removeSpinnerView(self.child)
                                      Utility.shared.stopAnimation(viewController: self)
                                      print(failure)
                                  }
                              }
                              alert.addAction(action)
                              alert.addAction(action1)
                              self.present(alert, animated: true, completion: nil)
                          }
                          else {
                              let message = getLanguage[(self.viewModel.loginModel?.message ?? "")] ?? (self.viewModel.loginModel?.message ?? "")
                              let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                              alertController.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                              self.present(alertController, animated: true, completion: nil)
                          }
                      }
                      else if self.viewModel.loginModel?.result.type  == "user"{
                          let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "email_already") as? String ?? "Enter valid Email"), preferredStyle: .alert)
                          let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
                          }
                          alert.addAction(action)
                          self.present(alert, animated: true, completion: nil)
                      }
                  }
                  else {
                      let message = getLanguage[(self.viewModel.loginModel?.message ?? "")] ?? (self.viewModel.loginModel?.message ?? "")
                      let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                      alertController.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                      self.present(alertController, animated: true, completion: nil)
                  }
              } onFailure: { (failure) in
                  self.removeSpinnerView(self.child)
              }
              
          }
          catch {
              print("Generic parser error")
          }
      }
      else {
      }
  }
  func authUI(_ authUI: FUIAuth, didFinish operation: FUIAccountSettingsOperationType, error: Error?) {
      print(error?.localizedDescription ?? "")
  }
}
