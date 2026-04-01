//
//  LoginModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 13/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import SwiftyJSON

class UserProfileModel {
    let title: String!
    let image: String!
    init(title: String, image: String) {
        self.title = title
        self.image = image
    }
}

class UserLoginModel {

    var result : UserLoginResultModel!
    var status : Bool!
    var message : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = UserLoginResultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
        message = json["message"].string ??  json["result"].stringValue
    }

}

class StripeStandardModel {
    
    var status : Bool!
    var message : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        status = json["status"].boolValue
        message = json["message"].string ?? json["result"].stringValue
    }

}
class UserLoginResultModel: Codable {

    var email : String!
    var emailVerified : Bool!
    var firstName : String!
    var qualification : String!
    var gender : String!
    var lastName : String!
    var phoneNumber : String!
    var phoneVerified : Bool!
    var referalUrl : String!
    var type : String!
    var userId : String!
    var userImage : String!

    var dateOfBirth : String!
    var message : String!
    var location : String!
    var latitude : String!
    var longitude : String!
    var token : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        email = json["email"].stringValue
        token = json["token"].stringValue
        emailVerified = json["email_verified"].boolValue
        firstName = json["first_name"].string ?? json["full_name"].stringValue
        gender = json["gender"].stringValue
        lastName = json["last_name"].stringValue
        if json["phone_number"].stringValue != "" {
            phoneNumber = json["phone_number"].stringValue
        }
        else {
            phoneNumber = json["phone"].stringValue
        }
        
        phoneVerified = json["phone_verified"].boolValue
        referalUrl = json["referal_url"].stringValue
        type = json["type"].stringValue
        userId = json["user_id"].stringValue
        userImage = json["user_image"].stringValue
        dateOfBirth = json["date_of_birth"].stringValue
        message = json["message"].stringValue
        qualification = json["qualification"].stringValue
        location = json["location"].stringValue
        latitude = json["latitude"].stringValue
        longitude = json["longitude"].stringValue
    }
    init(email: String = "", emailVerified: Bool = false, firstName: String = "", gender: String = "", lastName: String = "", phoneNumber: String = "", phoneVerified: Bool = false, referalUrl: String = "", type: String = "", userId: String = "", userImage: String = "", message: String = "", dateOfBirth: String = "", qualification: String = "", token: String = "") {
        self.email = email
        self.emailVerified = emailVerified
        self.firstName = firstName
        self.gender = gender
        self.lastName = lastName
        self.phoneNumber = phoneNumber
        self.phoneVerified = phoneVerified
        self.referalUrl = referalUrl
        self.type = type
        self.userId = userId
        self.userImage = userImage
        self.message = message
        self.dateOfBirth = dateOfBirth
        self.qualification = qualification
        self.longitude = ""
        self.token = token
        self.latitude = ""
    }
}
