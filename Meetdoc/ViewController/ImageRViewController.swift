//
//  ImageRViewController.swift
//  Meetdoc
//
//  Created by MAC-Air on 25/05/24.
//  Copyright © 2024 BTMani. All rights reserved.
//

import UIKit
import WebKit
//import ImageSlideshow

class ImageRViewController: UIViewController {
    
    @IBOutlet weak var webview: WKWebView!
    var viewModel = DoctorViewModel()
    @IBOutlet weak var docprofile: UIImageView!
    
    @IBOutlet weak var close: UIButton!
    
    var docdata : DoctorResultModel?
    var docdata1 = ""
    var doctorID = ""
//    var docdata : DoctorResultModel?
    override func viewDidLoad() {
        super.viewDidLoad()
//        self.webView.navigationDelegate = self
        self.close.isHidden = true
//        self.
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: "", fColor: "White", fontName: fontRegular18, imageName: "close_x", isLeft: true, vc: self, transparantView: true)
        self.loaddata()
//        self.docprofile.addSubview(/*<#T##UIView#>*/)
        self.docprofile.contentMode = .scaleAspectFit
//        self.navigationController.ish
//        print("URL\(docdata.doctorImage)")
//        self.docprofile.sd_setImage(with: URL(string: docdata?.doctorImage ?? ""), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
        // Do any additional setup after loading the view.
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: self)

//        self.configUI()
    }
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)

        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: self)
    }
    func loaddata(){
        self.viewModel.getDoctorData(user_id: UserDefaultModule.shared.getLoginData().userId ?? "", doctor_id: doctorID,  onSuccess: { (success) in
            if success {
                Utility.shared.stopAnimation(viewController: self)
//                self.tableView.reloadData()
//                print("printing\(self.docdata?.doctorImage)")
////                self.docprofile.sd_setImage(with: URL(string: self.docdata?.doctorImage ?? ""), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
            }
        }) { (failure) in
        }
//        self.docprofile.sd_setImage(with: URL(string: docdata.doctorImage!), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
        print("docdata1\(docdata1)")
        print("printing\(self.docdata?.doctorImage)")
//        var imageSource = [SDWebImageSource]()
//        //image check
//        imageSource.append(SDWebImageSource(urlString: docdata1, placeholder: #imageLiteral(resourceName: "placeholder"))!)
        
        let url = URL(string: docdata1)
        self.webview.load(URLRequest(url: url!))
//                self.docprofile.sd_setImage(with: URL(string: docdata1), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
    }

    @IBAction func closeact(_ sender: Any) {
        let backview = DoctorDetailsViewController()
        self.navigationController?.pushViewController(backview, animated: true)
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
    //    self.docprofile.sd_setImage(with: URL(string: docdata.doctorImage!), placeholderImage: #imageLiteral(resourceName: "doctorProfile"), completed: nil)
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension ImageRViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        Utility.shared.stopAnimation(viewController: self)
    }
}
