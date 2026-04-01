//
//  UserSignUpPage.swift
//  Meetdoc
//
//  Created by Arun Andiselvam on 18/09/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit
import ValidationComponents
//import FBSDKCoreKit
//import FacebookLogin
//import FacebookCore
import GoogleSignIn
import AuthenticationServices
import SwiftyJSON
import FirebaseAuthUI
import FirebasePhoneAuthUI
import PhoneNumberKit

class UserSignupViewController: UIViewController,UITextFieldDelegate {
    
    @IBOutlet weak var termsButton: UIButton!
    @IBOutlet weak var termsLabel: UILabel!

    @IBOutlet weak var facebookButton: UIButton!
   @IBOutlet weak var phoneNumbertextField: UITextField!
   @IBOutlet weak var appleButton: UIButton!
   @IBOutlet weak var signUpScrollView: UIScrollView!
   @IBOutlet weak var welcomeUserLbl: UILabel!
   @IBOutlet weak var signUpLbl: UILabel!
   @IBOutlet weak var firstNameTxt: UITextField!
   @IBOutlet weak var lastNameTxt: UITextField!
   @IBOutlet weak var emailTxt: UITextField!
   @IBOutlet weak var passwordTxt: UITextField!
   @IBOutlet weak var confirmPasswordTxt: UITextField!
   @IBOutlet weak var backBtn: UIButton!
   @IBOutlet weak var signUpBtn: UIButton!
   @IBOutlet weak var orLabel: UILabel!
   @IBOutlet weak var alreadyAccLbl: UILabel!
   @IBOutlet weak var signInBtn: UIButton!
   @IBOutlet weak var mobileLoginButton: UIButton!

   let child = SpinnerViewController()
   var predicate = EmailValidationPredicate()
   var delegate = UIApplication.shared.delegate as! AppDelegate
   var image = String()
   var signUpType = String()
   let language : NSDictionary = Utility().language()
   var userDetailDict = NSMutableDictionary()
   var viewModel = AuthenticationViewModel()
   
   // FUIMobileNumber Login
   let authUI = FUIAuth.defaultAuthUI()
   var isLogin = false
    
    
    var doctorID: String? = nil

   override func viewDidLoad() {
       super.viewDidLoad()
       self.configUI()
       
   }
   override func viewWillAppear(_ animated: Bool) {
       self.navigationController?.setNavigationBarHidden(true, animated: true)
       super.viewWillAppear(animated)
   }
   override func viewWillDisappear(_ animated: Bool) {
       self.navigationController?.setNavigationBarHidden(true, animated: true)
   }
   
   func configUI(){
       if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
           backBtn.transform = CGAffineTransform(rotationAngle: CGFloat.pi)
       }
       self.facebookButton.isHidden = true
       self.welcomeUserLbl.config(color: UIColor(named: "TitleColor"), font: titleFont, align: .left, text: "welcome_user")
       self.welcomeUserLbl.text = self.welcomeUserLbl.text?.replacingOccurrences(of: " ", with: "\n")
       self.signUpLbl.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .left, text: "sign_join")
       self.firstNameTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "firstname", Font: fontRegular16, setBorder: true)
       self.lastNameTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "lastname", Font: fontRegular16, setBorder: true)
       self.phoneNumbertextField.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "phoneno", Font: fontRegular16, setBorder: true)

       self.emailTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "emailaddress", Font: fontRegular16, setBorder: true)
       self.passwordTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "password", Font: fontRegular16, setBorder: true)
       self.confirmPasswordTxt.config(color: UIColor(named: "TitleColor"), align: .left, placeHolder: "confirm_password", Font: fontRegular16, setBorder: true)
       self.orLabel.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .center, text: "or")
       self.signUpBtn.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "sign_up")
       self.alreadyAccLbl.config(color: UIColor(named: "SubTitleColor"), font: fontRegular16, align: .left, text: "already have an account")
       self.signInBtn.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .left, title: "sign_in")
       self.mobileLoginButton.config(color: UIColor(named: "AppColor"), font: fontRegular16, align: .center, title: "login_with_mobile")
       
       
       self.termsLabel.config(color: UIColor(named: "TitleColor"), font: regular14, align: .left, text: "")
       let mainString = Utility.shared.language().value(forKey: "by continuing, agree our Terms of use & Privacy policy") ?? "by continuing, agree our Terms of use & Privacy policy"
       let subString = Utility.shared.language().value(forKey: "Privacy policy") ?? "Privacy policy"
       let range = (mainString as! NSString).range(of: subString as! String)
       let mutableAttributedString = NSMutableAttributedString(string: mainString as! String, attributes: [NSAttributedString.Key.font: regular14!])
       mutableAttributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(named: "AppColor")!, range: range)
       mutableAttributedString.addAttribute(NSAttributedString.Key.font, value: fontSemi14!, range: range)
       let subString1 = Utility.shared.language().value(forKey: "Terms of use") as? String ?? "Terms of use"
       let range1 = (mainString as! NSString).range(of: subString1)
       mutableAttributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(named: "AppColor")!, range: range1)
       mutableAttributedString.addAttribute(NSAttributedString.Key.font, value: fontSemi14!, range: range1)
       self.termsLabel.addGestureRecognizer(UITapGestureRecognizer(target:self, action: #selector(termsLabelAct(gesture:))))
       self.termsLabel.isUserInteractionEnabled = true
       self.termsLabel.attributedText = mutableAttributedString
       
       self.firstNameTxt.styleTextField()
       self.lastNameTxt.styleTextField()
       self.emailTxt.styleTextField()
       self.passwordTxt.styleTextField()
       self.confirmPasswordTxt.styleTextField()
       self.phoneNumbertextField.styleTextField()
       
       // MARK: Addon Mobile Number Login
       self.mobileLoginButton.isHidden = true
       let providers: [FUIAuthProvider] = [
           FUIPhoneAuth(authUI:FUIAuth.defaultAuthUI()!),
       ]
       self.authUI?.providers = providers
       self.authUI?.delegate = self
       let phoneGesture = UITapGestureRecognizer(target: self, action: #selector(self.privateDetailsViewGesture))
       self.phoneNumbertextField.addGestureRecognizer(phoneGesture)
       self.phoneNumbertextField.isHidden = true

   }
    @IBAction func termsLabelAct(gesture: UITapGestureRecognizer) {
        let termsRange = (self.termsLabel.text! as NSString).range(of: (Utility.shared.language().value(forKey: "Terms of use") as? String ?? "Terms of use"))
        let policyRange = (self.termsLabel.text! as NSString).range(of: (Utility.shared.language().value(forKey: "Privacy policy") as? String ?? "Privacy policy"))
        let pageObj = TermsAndCoditionPage()
        if gesture.didTapAttributedTextInLabel(label: self.termsLabel, inRange: termsRange) {
            pageObj.titleString = getLanguage["terms"] ?? "terms"
            pageObj.termsString = (delegate.adminData?.result.termsConditions.mainContent ?? "") + (delegate.adminData?.result.termsConditions.subContent ?? "")
            self.navigationController?.pushViewController(pageObj, animated: true)
        }
        else if gesture.didTapAttributedTextInLabel(label: self.termsLabel, inRange: policyRange) {
            pageObj.titleString = getLanguage["Privacy policy"] ?? "Privacy policy"
            pageObj.termsString = (self.delegate.adminData?.result.privacy.mainContent ?? "") + (self.delegate.adminData?.result.privacy.subContent ?? "")
            self.navigationController?.pushViewController(pageObj, animated: true)
        }
    }
   func getFBUserData() {
       /*if((AccessToken.current) != nil){
           self.createSpinnerView(self.child)
           print("enter into the getFBUserData function")
           
           GraphRequest(graphPath: "me", parameters: ["fields": "id,name,first_name,last_name,email,birthday,gender,location,hometown,about,likes,work,education,picture,photos"]).start(completionHandler: { (connection, result, error) -> Void in
               if (error == nil), let result = result as? [String: Any], let _ = result["email"] as? String {
                   print("FaceBook Details \(result)")
                   let resJson = JSON(result)
                   if resJson["email"].stringValue == "" {
                       let message = getLanguage["email_not_found"] ?? "email_not_found"
                       let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
                       alertController.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: nil))
                       self.present(alertController, animated: true, completion: nil)
                   }
                   else {
                       self.viewModel.SocialLogin(first_name: resJson["first_name"].stringValue, last_name: resJson["last_name"].stringValue, email: resJson["email"].stringValue, id: resJson["id"].stringValue, type: "facebook", gender: resJson["gender"].stringValue, language: UserDefaultModule().getAppLanguage(), image_url: resJson["picture","data","url"].stringValue, onSuccess: { [self] (success) in
                           self.removeSpinnerView(self.child)
                           if self.viewModel.loginModel?.status ?? false {
                               UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                               UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                               self.delegate.languageAndCurrency(doctorID: doctorID)
                               Utility.shared.registerPushServices()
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
           })
       }*/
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
           // self.view.endEditing(true)
           textField.resignFirstResponder()
           return true
       }else if(self.emailTxt.text == "" && self.passwordTxt.text == ""){
           //self.view.endEditing(true)
           return true
       }
       //         else if (textField == firstNameTxt  && textField == lastNameTxt){
       //       let inte: Int = Int(CInt(textField.text!)!)
       
       //            if inte < 30 && inte > 3 {
       //               return true
       //           }
       //        }
       else{
           textField.resignFirstResponder()
           return true
       }
   }
   @objc func privateDetailsViewGesture(_ sender: UITapGestureRecognizer? = nil) {
       if (sender?.view) != nil {
           isLogin = false
           phoneNumbertextField.resignFirstResponder()
           let phoneProvider = FUIAuth.defaultAuthUI()?.providers.first as! FUIPhoneAuth
           phoneProvider.signIn(withPresenting: self, phoneNumber: nil)
       }
   }
    
    @IBAction func termsButtonAct(_ sender: UIButton) {
        if sender.tag == 0 {
            self.termsButton.tag = 1
            self.termsButton.setImage(UIImage(named: "primary_checkbox"), for: .normal)
        }
        else {
            self.termsButton.tag = 0
            self.termsButton.setImage(UIImage(named: "Check_UnSel"), for: .normal)
        }
    }
    @IBAction func mobileLoginButtonAct(_ sender: UIButton) {
       isLogin = true
       let phoneProvider = FUIAuth.defaultAuthUI()?.providers.first as! FUIPhoneAuth
       phoneProvider.signIn(withPresenting: self, phoneNumber: nil)
   }
   @IBAction func signUpBtnTapped(_ sender: UIButton) {
       if ((firstNameTxt.text == "") || (lastNameTxt.text == "") || (emailTxt.text == "") ||
               (passwordTxt.text == "") || (confirmPasswordTxt.text == "")){
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "fill_fields") as? String ?? "fill_fields"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else if  ((self.firstNameTxt.text?.count)! < 3 || (self.firstNameTxt.text?.count)! > 30){
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "first_name_err") as? String ?? "email_error"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else if  ((self.lastNameTxt.text?.count)! < 3 || (self.lastNameTxt.text?.count)! > 30){
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "last_name_err") as? String ?? "email_error"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else if !self.predicate.evaluate(with: "\(self.emailTxt.text!)") {
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "email_error") as? String ?? "email_error"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else if passwordTxt.text?.count ?? 0 < 6 || passwordTxt.text?.count ?? 0 > 12 {
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "createPasswordDesc") as? String ?? "createPasswordDesc"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else if (!(passwordTxt.text == confirmPasswordTxt.text)){
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "password_mismatch") as? String ?? "password_mismatch"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       /*
       else if (self.phoneNumbertextField.text == "") {
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "please_choose_phone_number") as? String ?? "please_choose_phone_number"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       */
       else if self.termsButton.tag == 0 {
           let alert = UIAlertController(title: "", message: (Utility().language().value(forKey: "Accept our terms & Conditions") as? String ?? "Accept our terms & Conditions"), preferredStyle: .alert)
           let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
           }
           alert.addAction(action)
           self.present(alert, animated: true, completion: nil)
       }
       else{
           self.view.endEditing(true)
           self.createSpinnerView(self.child)
           self.viewModel.SignUpData(first_name: self.firstNameTxt.text!, last_name: self.lastNameTxt.text!, email: self.emailTxt.text!, password: self.passwordTxt.text!, phoneNumber: self.phoneNumbertextField.text!, onSuccess: { [self] (success) in
               print(success)
               self.removeSpinnerView(self.child)
               if self.viewModel.loginModel?.status ?? false {
                   UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                   UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                   self.delegate.languageAndCurrency(doctorID: doctorID)
                   self.delegate.callinit()
                   Utility.shared.registerPushServices()
               }
               else{
                   let alert = UIAlertController(title: "SignUp", message: getLanguage[self.viewModel.loginModel?.message ?? ""] ?? (self.viewModel.loginModel?.message ?? ""), preferredStyle: .alert)
                   let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
                       self.passwordTxt.text = ""
                       self.confirmPasswordTxt.text = ""
                   }
                   alert.addAction(action)
                   self.present(alert, animated: true, completion: nil)
               }
           }) { (failure) in
               self.removeSpinnerView(self.child)
           }
       }
   }
   
   @IBAction func fbLoginTapped(_ sender: UIButton) {
       /*if let accessToken = AccessToken.current{ // no need now
           print("accessToken: \(accessToken)")
           self.getFBUserData()
       }
       else{
           let completion = {(result:LoginResult) in
               print("result\(result)")
               switch result {
               case .success(let grantedPermissions, let declinedPermissions, let AccessToken):
                   print("grantedPermission: \(grantedPermissions), declinedPermission: \(declinedPermissions), AccessToken: \(AccessToken)")
                   print("check:\(declinedPermissions.description)")
                   if (declinedPermissions.contains("email"))
                   {
                       print("correct \(declinedPermissions.description)")
                       DispatchQueue.main.async {
                           let loginManager = LoginManager()
                           loginManager.logOut()
                       }
                   }else{
                       self.getFBUserData()
                   }
               default:
                   self.getFBUserData()
               }
           }
           let loginManagerobj = LoginManager()
           loginManagerobj.logIn(permissions: [.publicProfile, .email], viewController: self, completion: completion)
       }*/
   }
   
   @IBAction func showPassword(_ sender: UIButton) {
       self.passwordTxt.isSecureTextEntry = !self.passwordTxt.isSecureTextEntry
       sender.imageView?.tintColor = self.passwordTxt.isSecureTextEntry == true ? UIColor(named: "SubTitleColor") : UIColor(named: "AppColor")
   }
   
   @IBAction func showConfirmPassword(_ sender: UIButton) {
       self.confirmPasswordTxt.isSecureTextEntry = !self.confirmPasswordTxt.isSecureTextEntry
       sender.imageView?.tintColor = self.confirmPasswordTxt.isSecureTextEntry == true ? UIColor(named: "SubTitleColor") : UIColor(named: "AppColor")
       
   }
    @IBAction func googleLoginTapped(_ sender: UIButton) {
        let signInConfig = GIDConfiguration.init(clientID: GOOGLE_CLIENT_KEY)
        GIDSignIn.sharedInstance.signIn(with: signInConfig, presenting: self) { user, error in
            guard error == nil else {
                Utility.shared.stopAnimation(viewController: self)
                return
            }
            guard let user = user else {
                Utility.shared.stopAnimation(viewController: self)
                return
            }
            self.createSpinnerView(self.child)
            self.viewModel.SocialLogin(first_name: user.profile?.name ?? "", last_name: user.profile?.familyName ?? "", email: user.profile?.email ?? "", id: user.userID ?? "", type: "google", gender: "", language: UserDefaultModule().getAppLanguage(), image_url: user.profile?.imageURL(withDimension: 100)?.absoluteString ?? "", onSuccess: { [self] (success) in
                self.removeSpinnerView(self.child)
                if self.viewModel.loginModel?.status ?? false {
                    UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                    UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                    self.delegate.languageAndCurrency(doctorID: doctorID)
                    Utility.shared.registerPushServices()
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
            // If sign in succeeded, display the app's main content View.
        }
        
    }
   
   @IBAction func signInBtnTapped(_ sender: UIButton) {
       self.navigationController?.popViewController(animated: true)
   }
   @IBAction func appleLoginButtonAct(_ sender: UIButton) {
       if #available(iOS 13.0, *) {
           let appleIDProvider = ASAuthorizationAppleIDProvider()
           let request = appleIDProvider.createRequest()
           
           request.requestedScopes = [.fullName, .email]
           
           let authorizationController = ASAuthorizationController(authorizationRequests: [request])
           
           authorizationController.delegate = self
           
           authorizationController.presentationContextProvider = self
           
           authorizationController.performRequests()
       } else {
           // Fallback on earlier versions
       }
   }
   @IBAction func backBtnTapped(_ sender: UIButton) {
       self.navigationController?.popViewController(animated: true)
       
   }
   
   @IBAction func appleButtonAct(_ sender: UIButton) {
   }
}
@available(iOS 13.0, *)
extension UserSignupViewController: ASAuthorizationControllerDelegate {
   
   // ASAuthorizationControllerDelegate function for authorization failed
   func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
       
       print(error.localizedDescription)
       
   }
   
   // ASAuthorizationControllerDelegate function for successful authorization
   
   func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
       
       if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
           
           // Create an account as per your requirement
           
           let appleId = appleIDCredential.user
           
           let appleUserEmail = appleIDCredential.email
           var userData = UserDefaultModule.shared.getAppleLoginData()
           if appleUserEmail != ""  && appleUserEmail != nil{
               userData.email = appleUserEmail ?? ""
               userData.first_name = appleIDCredential.fullName?.givenName ?? ""
               userData.last_name = appleIDCredential.fullName?.familyName ?? ""
               userData.user_id = appleId
               UserDefaultModule.shared.setAppleLogin(fName: userData.first_name, lName: userData.last_name, Id: userData.user_id, email: userData.email)
           }
           else {
               userData.user_id = appleId
           }
           self.createSpinnerView(self.child)
           self.viewModel.SocialLogin(first_name: userData.first_name, last_name: userData.last_name, email: userData.email, id: userData.user_id , type: "apple", gender: "", language: UserDefaultModule().getAppLanguage(), image_url: "", onSuccess: { [self] (success) in
               self.removeSpinnerView(self.child)
               if self.viewModel.loginModel?.status ?? false {
                   UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                   UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                   self.delegate.languageAndCurrency(doctorID: doctorID)
                   Utility.shared.registerPushServices()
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
       else if let passwordCredential = authorization.credential as? ASPasswordCredential {
           
           let appleUsername = passwordCredential.user
           
           let applePassword = passwordCredential.password
           //Write your code
       }
       
   }
   
}

@available(iOS 13.0, *)
extension UserSignupViewController: ASAuthorizationControllerPresentationContextProviding {
   
   //For present window
   
   func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
       
       return self.view.window!
       
   }
   
}

extension UserSignupViewController: FUIAuthDelegate {
   func authUI(_ authUI: FUIAuth, didSignInWith authDataResult: AuthDataResult?, error: Error?) {
       print(error?.localizedDescription ?? "")
       if error == nil {
           print(authDataResult?.user.phoneNumber ?? "")
           let phoneNumberKit = PhoneNumberKit()
           do {
               let phoneNumbers = try phoneNumberKit.parse(authDataResult?.user.phoneNumber ?? "")
               if self.isLogin {
                   self.createSpinnerView(self.child)
                   self.viewModel.MobileLogin(mobilenumber: "\(phoneNumbers.countryCode)\(phoneNumbers.nationalNumber)", type: "user") { [self] (success) in
                       self.removeSpinnerView(self.child)
                       if self.viewModel.loginModel?.status ?? false {
                           UserDefaultModule.shared.setUserLoginData(self.viewModel.loginModel?.result)
                           UserDefaults.standard.set("\(self.viewModel.loginModel?.result.userId ?? "0")", forKey: "user_id")
                           self.delegate.languageAndCurrency(doctorID: doctorID)
                           Utility.shared.registerPushServices()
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
               else {
                   self.phoneNumbertextField.text = "+\(phoneNumbers.countryCode)\(phoneNumbers.nationalNumber)"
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

