//
//  StripeWebViewController.swift
//  Meetdoc
//
//  Created by Ajmal on 19/01/23.
//  Copyright © 2023 Hitasoft. All rights reserved.
//

import UIKit
import SwiftyJSON
import AVFoundation
import WebKit
import NVActivityIndicatorView
//import FacebookCore
import Toast_Swift

protocol stripeDelegate {
    func stripeRedirectAct(message: String)
}

class StripeWebViewController: UIViewController, WKUIDelegate {
    
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    @IBOutlet var backView: UIView!
    @IBOutlet var stripePriveTextField: UITextField!
    @IBOutlet var stripePublicTextField: UITextField!
    @IBOutlet var saveBtnView: UIView!
    @IBOutlet var saveBtn: UIButton!
    var viewModel = StripeViewModel()
    var delegate: stripeDelegate?
    
    var flag = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if payment_type == "manual"{
            self.view.addSubview(indicatorView)
            self.webView.isHidden = true
            self.loader.isHidden = true
            self.configUI()
        }else{
            self.configWebView()
            self.backView.isHidden = true
        }
    }
    
    func configWebView() {
        self.webView.backgroundColor = .white
        self.webView.scrollView.backgroundColor = .white
        self.webView.uiDelegate = self
        self.webView.addSubview(indicatorView)
        Utility().startAnimation(viewController: self)
        self.webView.navigationDelegate = self
        self.loader.hidesWhenStopped = true
        self.webView.translatesAutoresizingMaskIntoConstraints = false
        self.loader.isHidden = true
        DispatchQueue.main.async {
            print("print the url \(stripeURL)")
            guard let url = URL(string: "\(stripeURL)") else { return }
            self.webView.load(URLRequest(url: url))
        }
    }
    func loadDate(){
        Utility().startAnimation(viewController: self)
        self.viewModel.viewStripekey(user_id: "\(UserDefaultModule().getCurrentUserID() ?? "")", onSuccess: { (success) in
            Utility().stopAnimation(viewController: self)
            
            if self.viewModel.viewStripeData?.result.stripe_publickey != "" {
                self.stripePriveTextField.text = self.viewModel.viewStripeData?.result.stripe_privatekey ?? ""
                self.stripePublicTextField.text = self.viewModel.viewStripeData?.result.stripe_publickey ?? ""
            }
            
        }) { (failure) in
            Utility().stopAnimation(viewController: self)
        }
    }
    func configUI(){
        self.stripePublicTextField.config(color: UIColor(named: "secondary_text") ?? .white, align: .left, placeHolder: "stripe_publicKey", Font: regularFont)
        self.stripePriveTextField.config(color: UIColor(named: "secondary_text") ?? .white, align: .left, placeHolder: "stripe_privateKey", Font: regularFont)
        self.saveBtn.config(color: UIColor(named: "White"), font: regular14, align: .center, title: "save")
        self.saveBtnView.cornerViewMiniumRadius()
        self.loadDate()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        if payment_type == "manual"{
            self.navigationController?.NavigationBarWithBackButtonAndTitle(title: Utility().language().value(forKey: "payout_preference") as? String ?? "", fColor: "White", fontName: fontRegular18, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        }else{
            self.navigationController?.NavigationBarWithBackButtonAndTitle(title: "", fColor: "White", fontName: fontRegular18, imageName: "close_x", isLeft: true, vc: self, transparantView: false)
        }
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
        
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
    
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    
    @IBAction func saveBtnTapped(_ sender: Any) {
        if self.stripePriveTextField.text == "" || self.stripePublicTextField.text == ""{
            self.view.makeToast(Utility().language().value(forKey: "fill_fields") as? String)
        }else{
            Utility().startAnimation(viewController: self)
            print("1ST TextField text :\(self.stripePriveTextField.text ?? "")")
            print("2ND TextField text :\(self.stripePublicTextField.text ?? "")")
            self.viewModel.saveStripekey(user_id: "\(UserDefaultModule().getCurrentUserID() ?? "")", stripe_secretkey: self.stripePublicTextField.text ?? "", stripe_privatekey: self.stripePriveTextField.text ?? "", onSuccess: { (success) in
                Utility().stopAnimation(viewController: self)
                let alert = UIAlertController(title: "", message: self.viewModel.saveStripeData?.result, preferredStyle: .alert)
                let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
                    self.navigationController?.popViewController(animated: true)
                }
                alert.addAction(action)
                self.present(alert, animated: true, completion: nil)
                
                
            }) { (failure) in
                Utility().stopAnimation(viewController: self)
            }
        }
    }
    
}


extension StripeWebViewController: WKNavigationDelegate {
    //MARK: WebKit navigation delegate
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print("ERROR LOADING \(error.localizedDescription)")
        Utility().stopAnimation(viewController: self)
    }
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if self.flag {
            Utility().stopAnimation(viewController: self)
        }
    }
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        let url = webView.url?.absoluteString ?? ""
        let codeval = url.components(separatedBy: "code=").last ?? ""
        print("check-->:\(codeval)")
        self.flag = false
        Utility().startAnimation(viewController: self)
        self.viewModel.connectHostAccount(user_id: (UserDefaultModule().getCurrentUserID() ?? "") as String, code: codeval, onSuccess: { (success) in
            if ((self.viewModel.settingData?.status) == true) {
                Utility().stopAnimation(viewController: self)
                self.delegate?.stripeRedirectAct(message: "sucessfully created")
                self.navigationController?.popViewController(animated: true)
            } else {
                Utility().stopAnimation(viewController: self)
                self.delegate?.stripeRedirectAct(message: (self.viewModel.settingData?.result ?? ""))
                self.navigationController?.popViewController(animated: true)
            }
        }) { (failure) in
            self.flag = true
            Utility().stopAnimation(viewController: self)
        }
    }
}

extension StripeWebViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == stripePriveTextField {
            self.stripePublicTextField.becomeFirstResponder()
        }
        else {
            self.stripePublicTextField.endEditing(true)
        }
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if string.containsEmoji {
            return false
        }
        return true
    }
}
