//
//  ActivateCalendarModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 23/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import SwiftyJSON

class ActivateCalendarModel {

    var result : ActivateCalendarResultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = ActivateCalendarResultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }
}
class ActivateCalendarResultModel {

    var bookingType : String!
    var consultFees : Int!
    var consultTime : String!
    var dayoff : Bool!
    var holiday : [String]!
    var offdate : [Int]!
    var booked_dates : [Int]!
    var policyId : String!
    var policyName : String!
   // var slots : [SlotModel]!
    
    var monday : [SlotModel]!
    var tuesday : [SlotModel]!
    var wednesday : [SlotModel]!
    var thursday : [SlotModel]!
    var friday : [SlotModel]!
    var saturday : [SlotModel]!
    var sunday: [SlotModel]!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        bookingType = json["booking_type"].stringValue
        consultFees = json["consult_fees"].intValue
        consultTime = json["consult_time"].stringValue
        dayoff = json["dayoff"].boolValue
        holiday = [String]()
        let holidayArray = json["holiday"].arrayValue
        for holidayJson in holidayArray{
            holiday.append(holidayJson.stringValue)
        }
        booked_dates = [Int]()
        let bookedArray = json["booked_dates"].arrayValue
        for offdateJson in bookedArray{
            booked_dates.append(offdateJson.intValue)
        }
        offdate = [Int]()
        let offdateArray = json["offdate"].arrayValue
        for offdateJson in offdateArray{
            offdate.append(offdateJson.intValue)
        }

        policyId = json["policy_id"].stringValue
        policyName = json["policy_name"].stringValue
//        slots = [SlotModel]()
//        let slotsArray = json["slots"].arrayValue
//        for slotsJson in slotsArray{
//            let value = SlotModel(fromJson: slotsJson)
//            slots.append(value)
//        }
        let slotsArray = json["monday"].arrayValue
        let slotsArray2 = json["tuesday"].arrayValue
        let slotsArray3 = json["wednesday"].arrayValue
        let slotsArray4 = json["thursday"].arrayValue
        let slotsArray5 = json["friday"].arrayValue
        let slotsArray6 = json["saturday"].arrayValue
        let slotsArray7 = json["sunday"].arrayValue
        monday = [SlotModel]()
        tuesday = [SlotModel]()
        wednesday = [SlotModel]()
        thursday = [SlotModel]()
        friday = [SlotModel]()
        saturday = [SlotModel]()
        sunday = [SlotModel]()
        for slotsJson in slotsArray{
                    let value = SlotModel(fromJson: slotsJson)
                    monday.append(value)
                }
                for slotsJson in slotsArray2{
                    //tuesday = [SlotModel]()
                    let value = SlotModel(fromJson: slotsJson)
                    tuesday.append(value)
                }
                for slotsJSON in slotsArray3{
                  //  wednesday = [SlotModel]()
                    let value = SlotModel(fromJson: slotsJSON)
                    wednesday.append(value)
                }
                for slotsJSON in slotsArray4{
                   // thursday = [SlotModel]()
                    let value = SlotModel(fromJson:slotsJSON)
                    thursday.append(value)
                }
                for slotsJSON in slotsArray5{
                   // friday = [SlotModel]()
                    let value = SlotModel(fromJson:slotsJSON)
                    friday.append(value)
                }
                for slotsJSON in slotsArray6{
                  //  saturday = [SlotModel]()
                    let value = SlotModel(fromJson:slotsJSON)
                    saturday.append(value)
                }
                for slotsJSON in slotsArray7{
                   // sunday = [SlotModel]()
                    let value = SlotModel(fromJson: slotsJSON)
                    sunday.append(value)
                }
    }
    init(bookingType : String = "", consultFees : Int = 0, consultTime : String = "", dayoff : Bool = false, holiday : [String] = [String](), offdate: [Int] = [Int](), policyId: String = "",monday : [SlotModel] = [SlotModel](),tuesday:[SlotModel] = [SlotModel](),wednesday:[SlotModel] = [SlotModel](),thursday:[SlotModel] = [SlotModel](),friday:[SlotModel] = [SlotModel](),saturday:[SlotModel] = [SlotModel](),sunday:[SlotModel] = [SlotModel](), policyName: String = ""/*, slots : [SlotModel] = [SlotModel]()*/) {
        self.bookingType = bookingType
        self.consultFees = consultFees
        self.consultTime = consultTime
        self.dayoff = dayoff
        self.offdate = offdate
        self.policyId = policyId
        self.policyName = policyName
        self.monday = monday
        self.tuesday = tuesday
        self.wednesday = wednesday
        self.thursday = thursday
        self.friday = friday
        self.saturday = saturday
        self.sunday = sunday
  //      self.slots = slots
        self.holiday = holiday
    }
}

class SlotModel {
    var slotFromTime: String!
    var slotToTime: String!
    var type: String!
    var day:String!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        slotFromTime = json["slot_fromtime"].stringValue
        slotToTime = json["slot_totime"].stringValue
        type = json["type"].stringValue
        day = json["day"].stringValue
    }
    init(slotFromTime: String = "", slotToTime: String = "", type: String = "", day: String = "") {
        self.slotFromTime = slotFromTime
        self.slotToTime = slotToTime
        self.type = type
        self.day = day
    }
}

class validateAmountModel {

    var message : String!
    var status : Bool!
    var mimumAmount : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        message = json["message"].stringValue
        status = json["status"].boolValue
        mimumAmount = json["minimum_amount"].stringValue
    }
}
