//
//  PrescriptionModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 03/12/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import SwiftyJSON

class PrescriptionListModel {

    var results : [PrescriptionResultModel]!
    var reservation : ReservationModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let reservationJson = json["reservation"]
        if !reservationJson.isEmpty{
            reservation = ReservationModel(fromJson: reservationJson)
        }
        results = [PrescriptionResultModel]()
        let resultsArray = json["results"].arrayValue
        for resultsJson in resultsArray{
            let value = PrescriptionResultModel(fromJson: resultsJson)
            results.append(value)
        }
        status = json["status"].boolValue
    }
}
class PrescriptionResultModel {

    var direction : [String]!
    var drugStrength : String!
    var duration : String!
    var frequency : String!
    var id : String!
    var instruction : String!
    var medicineName : String!
    var route : String!
    
    var doctor_name : String!
    var date : String!
    var time : String!
    var image_precription_url : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        direction = [String]()
        let directionArray = json["direction"].arrayValue
        for directionJson in directionArray{
            direction.append(directionJson.stringValue)
        }
        drugStrength = json["drug_strength"].stringValue
        duration = json["duration"].stringValue
        frequency = json["frequency"].stringValue
        id = json["id"].stringValue
        instruction = json["instruction"].stringValue
        medicineName = json["medicine_name"].stringValue
        route = json["route"].stringValue
        
        doctor_name = json["doctor_name"].stringValue
        date = json["date"].stringValue
        time = json["time"].stringValue
        image_precription_url = json["image_precription_url"].stringValue
        
    }
    init(direction: [String] = [String](), drugStrength: String = "", duration: String = "", frequency: String = "", id: String = "", instruction: String = "", medicineName: String = "", route: String = "") {
        self.direction = direction
        self.drugStrength = drugStrength
        self.duration = duration
        self.frequency = frequency
        self.id = id
        self.instruction = instruction
        self.medicineName = medicineName
        self.route = route
    }
}
class AddPrescriptionResultModel {

    var message : String!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        message = json["message"].stringValue
        status = json["status"].boolValue
    }
}
class ReservationModel {

    var address : String!
    var firstname : String!
    var hostid : String!
    var profileImage : String!
    var slotType : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        address = json["address"].stringValue
        firstname = json["firstname"].stringValue
        hostid = json["hostid"].stringValue
        profileImage = json["profile_image"].stringValue
        slotType = json["slot_type"].stringValue
    }
}

class medicineListModel : Codable {
    var medicine_name : String!
    var drug_strength : String!
    var frequency : String!
    var duration : String!
    var route : String!
    var direction : [String]!
    var instruction : String!
    var id : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        medicine_name = json["medicine_name"].stringValue
        drug_strength = json["drug_strength"].stringValue
        frequency = json["frequency"].stringValue
        duration = json["duration"].stringValue
        route = json["route"].stringValue
        direction = [String]()
        let imageArray = json["direction"].arrayValue
        for imageData in imageArray{
            direction.append(imageData.stringValue)
        }
        instruction = json["instruction"].stringValue
        id = json["id"].stringValue
    }
}
