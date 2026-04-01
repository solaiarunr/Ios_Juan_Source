//
//  SavePrescriptionViewController.swift
//  Meetdoc
//
//  Created by HTS-PRO on 25/03/24.
//  Copyright © 2024 BTMani. All rights reserved.
//

import UIKit

class SavePrescriptionViewController: UIViewController, medicineDelegate {
    
    
    @IBOutlet var saveBtnView: UIView!
    @IBOutlet var saveBtn: UIButton!
    @IBOutlet var prescriptionListTableView: UITableView!
    @IBOutlet var AddprescriptionBtnView: UIView!
    @IBOutlet var AddprescriptionBtn: UIButton!
    @IBOutlet var noitemLbl: UILabel!
    @IBOutlet var noItemStackView: UIStackView!
    
    var listModel = [medicineListModel]()
    var booking_id = ""
    var medicine_details = ""
    var viewModel = PrescriptionViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.configUI()
        self.prescriptionListTableView.delegate = self
        self.prescriptionListTableView.dataSource = self
        self.noItemStackView.isHidden = true
        self.prescriptionListTableView.reloadData()
        self.view.addSubview(indicatorView)
        print("self.listModel.count \(self.listModel.count)")
    }
    override func viewWillAppear(_ animated: Bool) {
        let encodedData = try! JSONEncoder().encode(self.listModel)
        let jsonString = String(data: encodedData,encoding: .utf8)
        self.medicine_details = (jsonString! as NSString).replacingOccurrences(of: "\\", with: "")
        print("MedicineDetails: \(String(describing: self.medicine_details))")
        if self.listModel.count == 0 {
            self.noItemStackView.isHidden = false
        }else{
            self.noItemStackView.isHidden = true
        }
        self.navigationController?.NavigationBarWithBackButtonAndTitle(title: Utility().language().value(forKey: "add_prescription") as? String ?? "", fColor: "White", fontName: fontRegular18, imageName: "left_arrow", isLeft: true, vc: self, transparantView: false)
        
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            if isLeft == 0 {
                if self.listModel.count == 0 {
                    self.removeMed()
                }else{
                    let alert = UIAlertController(title: "Alert", message: (Utility().language().value(forKey: "remove_medicine")) as? String ?? "remove_medicine" , preferredStyle: .alert)
                    let action = UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel) { (UIAlertAction) in
                        self.listModel.removeAll()
                        self.removeMed()
                    }
                    let cancel = UIAlertAction(title: (getLanguage["cancel"] ?? "cancel").capitalized, style: .default, handler: { (action) -> Void in
                    })
                    alert.addAction(action)
                    alert.addAction(cancel)
                    self.present(alert, animated: true, completion: nil)
                }
            }
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    func configUI(){
        
        self.prescriptionListTableView.register(UINib(nibName: "SavePrescriptionTableViewCell", bundle: nil), forCellReuseIdentifier: "SavePrescriptionTableViewCell")
        self.noitemLbl.config(color: UIColor(named: "TitleColor"), font: regularFont, align: .center, text: "no_medicine")
        self.AddprescriptionBtnView.cornerViewMiniumRadius()
        self.saveBtnView.cornerViewMiniumRadius()
        self.saveBtn.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "send_to_patient")
        self.AddprescriptionBtn.config(color: UIColor(named: "White"), font: fontRegular16, align: .center, title: "add_more_medicine")
    }
    
    func removeMed(){
        if let viewControllers = self.navigationController?.viewControllers {
            if viewControllers.count >= 3 {
                print("Working..")
                let thirdViewController = viewControllers[2]
                self.navigationController?.popToViewController(thirdViewController, animated: true)
            }else{
                print("NotWorking..")
            }
        }
        
    }
    func medicineAct(_ model: [medicineListModel]) {
        self.listModel = model
        self.prescriptionListTableView.delegate = self
        self.prescriptionListTableView.dataSource = self
        self.prescriptionListTableView.reloadData()
    }
    
    @IBAction func saveBtnAct(_ sender: Any) {
        
        if self.listModel.count == 0 {
            
        }else{
            Utility.shared.startAnimation(viewController: self)
            self.viewModel.AddPrescription(user_id: (UserDefaultModule.shared.getLoginData().userId ?? ""), booking_id: self.booking_id, medicine_details: self.medicine_details) { (success) in
                
                Utility.shared.stopAnimation(viewController: self)
                let alert = UIAlertController(title: nil, message: (getLanguage[(self.viewModel.addPrescriptionModel?.message ?? "")] ?? (self.viewModel.addPrescriptionModel?.message ?? "")), preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: getLanguage["OK"] ?? "OK", style: .cancel, handler: { (UIAlertAction) in
                    if (self.viewModel.addPrescriptionModel?.status ?? false) {
                        self.removeMed()
                    }
                }))
                self.present(alert, animated: true, completion: nil)
            } onFailure: { (failure) in
                Utility.shared.stopAnimation(viewController: self)
            }
        }
    }
    
    @IBAction func AddPrescriptionBtnAct(_ sender: Any) {
        let PageObj = AddEditPrescriptionViewController()
        PageObj.delegate = self
        PageObj.listModel = self.listModel
        self.navigationController?.pushViewController(PageObj, animated: true)
    }
    
}
extension SavePrescriptionViewController: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listModel.count
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SavePrescriptionTableViewCell") as! SavePrescriptionTableViewCell
        cell.medicineLbl.text = "\(Utility().language().value(forKey: "medicine") as? String ?? "")" + " " + "\(indexPath.row + 1)"
        cell.editBtn.tag = indexPath.row
        cell.editBtn.addTarget(self, action: #selector(self.editAct(_:)), for: .touchUpInside)
        cell.deleteBtn.tag = indexPath.row
        cell.deleteBtn.addTarget(self, action: #selector(self.deleteAct(_:)), for: .touchUpInside)
        
        return cell
    }
    @objc func deleteAct(_ sender: UIButton) {
        let alert = UIAlertController(title: "Alert", message: (Utility().language().value(forKey: "remove_prescription")) as? String ?? "remove_prescription" , preferredStyle: .alert)
        let action = UIAlertAction(title: getLanguage["yes"] ?? "yes", style: .cancel) { (UIAlertAction) in
            self.listModel.remove(at: sender.tag)
            self.prescriptionListTableView.reloadData()
            if self.listModel.count == 0 {
                self.noItemStackView.isHidden = false
                self.removeMed()
            }else{
                self.noItemStackView.isHidden = true
            }
        }
        let cancel = UIAlertAction(title: (getLanguage["no"] ?? "no").capitalized, style: .default, handler: { (action) -> Void in
        })
        alert.addAction(action)
        alert.addAction(cancel)
        self.present(alert, animated: true, completion: nil)
    }
    
    @objc func editAct(_ sender: UIButton) {
        let pageObj = AddEditPrescriptionViewController()
        pageObj.delegate = self
        pageObj.viewtype = "edit"
        pageObj.editlistModel = self.listModel[sender.tag]
        pageObj.listModel = self.listModel
        pageObj.index = sender.tag
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    
    
}
