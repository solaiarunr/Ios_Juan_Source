//
//  HostListModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 04/02/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import SwiftyJSON


class BookingHistoryModel{

    var result : [BookingHistoryResultModel]!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        result = [BookingHistoryResultModel]()
        let resultArray = json["result"].arrayValue
        for resultJson in resultArray{
            let value = BookingHistoryResultModel(fromJson: resultJson)
            result.append(value)
        }
        status = json["status"].boolValue
    }
}
class BookingHistoryResultModel {

    var bookingDate : Int!
    var bookingId : String!
    var bookingReason : [BookingReasonModel]!
    var bookingType : String!
    var cancelStatus : Bool!
    var chatId : String!
    var consultFees : String!
    var content : String!
    var currency : String!
    var doctorId : String!
    var lastMessage : String!
    var location : String!
    var paytoken : String!
    var deleteStatus : Bool!
    var policyName : String!
    var rating : String!
    var review : String!
    var reviewId : String!
    var slotBookingtype : String!
    var speciality : String!
    var status : String!
    var stripePublishkey : String!
    var time : String!
    var userId : String!
    var userImage : String!
    var userName : String!
    var type: String!
    var createdDate: Int!
    var isVideovisit: Bool!
    var grandTotal : String!
    var sitefees : String!
    var tax : String!
    var orderstatus: String!
    var currencycode: String!
    var convertedcurrencycode: String!
    var price: String!
    var utcappstart: String!
    var timezone: String!
    init(chatId: String = "", userName: String = "", userImage: String = "", bookingID: String = "") {
        self.chatId = chatId
        self.userName = userName
        self.userImage = userImage
        
    }
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        deleteStatus = json["delete_status"].boolValue
        bookingDate = json["booking_date"].intValue
        bookingId = json["booking_id"].stringValue
        bookingReason = [BookingReasonModel]()
        let bookingReasonArray = json["booking_reason"].arrayValue
        for bookingReasonJson in bookingReasonArray{
            let value = BookingReasonModel(fromJson: bookingReasonJson)
            bookingReason.append(value)
        }
        utcappstart = json["utcappstart"].stringValue
        timezone = json["timezone"].stringValue
        bookingType = json["booking_type"].stringValue
        cancelStatus = json["cancel_status"].boolValue
        chatId = json["chat_id"].stringValue
        consultFees = String(format: "%.2f", (json["doctor_fees"].stringValue.replacingOccurrences(of: ",", with: "")).doubleValue)
        grandTotal = String(format: "%.2f", (json["grand_total"].stringValue.replacingOccurrences(of: ",", with: "")).doubleValue)
        sitefees = String(format: "%.2f", (json["sitefees"].stringValue.replacingOccurrences(of: ",", with: "")).doubleValue)
        tax = String(format: "%.2f", (json["tax"].stringValue.replacingOccurrences(of: ",", with: "")).doubleValue)
        content = json["content"].stringValue
        currency = json["currency"].stringValue
        doctorId = json["doctor_id"].stringValue
        lastMessage = json["last_message"].stringValue
        location = json["location"].stringValue
        paytoken = json["paytoken"].stringValue
        policyName = json["policy_name"].stringValue
        rating = json["rating"].stringValue
        review = json["review"].stringValue
        reviewId = json["review_id"].stringValue
        slotBookingtype = json["slot_bookingtype"].stringValue
        speciality = json["speciality"].stringValue
        status = json["status"].stringValue
        stripePublishkey = json["stripe_publishkey"].stringValue
        time = json["time"].stringValue
        userId = json["user_id"].stringValue
        userImage = json["user_image"].stringValue
        userName = json["user_name"].stringValue
        type = json["type"].stringValue
        createdDate = json["createddate"].intValue
        isVideovisit = json["isVideovisit"].bool ?? json["visitability"].boolValue
        orderstatus = json["orderstatus"].stringValue
        currencycode = json["currencycode"].stringValue
        convertedcurrencycode = json["convertedcurrencycode"].stringValue
        price = json["price"].stringValue
    }
}

class BookingReasonModel {

    var id : Int!
    var name : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        id = json["id"].intValue
        name = json["name"].stringValue
    }
}
