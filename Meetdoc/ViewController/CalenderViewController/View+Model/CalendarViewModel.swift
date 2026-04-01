//
//  CalendarViewModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 23/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import Alamofire
import SwiftyJSON
class CalendarViewModel {
    
    var adminModel: AdminListPropertyModel?
    var activateCalendwdarModel: ActivateCalendarModel?
    var setCalenderModel: UserLoginModel?
    var validateModel: validateAmountModel?

    public func getCalenderData(user_id: String, onSuccess success: @escaping (String) -> Void, onFailure failure: @escaping (String) -> Void){
        
        let parameter: [String: Any] = ["user_id":user_id, "language": Utility.shared.getLanguageCode()]
    
        ParsingFunction().postDataCall(subURl: calendar_URL, params: parameter, onSuccess: { (result) in
            let rootclass = ActivateCalendarModel.init(fromJson: result)
            self.activateCalendwdarModel = rootclass
            print(result)
            success("Success")
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func getAdminListProperties(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
        let parameter: [String: Any] = ["language": Utility.shared.getLanguageCode()]

        ParsingFunction().postDataCall(subURl: Get_admin_datas, params: parameter, onSuccess: { (result) in
            let rootclass = AdminListPropertyModel.init(fromJson: result)
            self.adminModel = rootclass
            print(result)
            success(rootclass.status)
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func setCalendarSetting(user_id: String,caledarData: ActivateCalendarResultModel, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let tm = "\(TimeZone.autoupdatingCurrent.description)"          //MARK: TimeZone Issue Fixes
               let zone = tm.components(separatedBy: " ")
               let timeZone1 = "\(zone.first ?? "")"
        
        let currentTimeZone = TimeZone.current
        print("Current Time Zone: \(currentTimeZone.identifier)")
        
        var secondsFromGMT: Int { return TimeZone.current.secondsFromGMT() }
        let timeZone = (caledarData.dayoff ?? false) ? "" : "+\(secondsFromGMT/3600).\(secondsFromGMT%3600)"
        var holiday = Utility.shared.jsonString(from: caledarData.holiday)
        if caledarData.holiday.count == 0 {
            holiday = ""
        }
//        var slots = Utility.shared.filterDictToString(caledarData.slots)
//        if caledarData.slots.count == 0 {
//            slots = ""
//        }
        let monday = Utility.shared.filterDictToString(caledarData.monday)
        let tuesday = Utility.shared.filterDictToString(caledarData.tuesday)
        let wednesday = Utility.shared.filterDictToString(caledarData.wednesday)
        let thursday = Utility.shared.filterDictToString(caledarData.thursday)
        let friday = Utility.shared.filterDictToString(caledarData.friday)
        let saturday = Utility.shared.filterDictToString(caledarData.saturday)
        let sunday = Utility.shared.filterDictToString(caledarData.sunday)
        var parameter = [String: Any]()
        let day = ["monday":monday]
        let day2 = ["tuesday":tuesday]
        let day3 = ["wednesday":wednesday]
        let day4 = ["thursday":thursday]
        let day5 = ["friday":friday]
        let day6 = ["saturday":saturday]
        let day7 = ["sunday":sunday]
        var holy = NSMutableArray()

//        let parameter: [String: Any] = ["user_id":user_id, "booking_type": caledarData.bookingType ?? "", "slots": slots, "consult_time": caledarData.consultTime ?? "", "offdate": "\(caledarData.offdate ?? [Int]())", "consult_fees": (caledarData.consultFees ?? ""), "holiday": holiday, "policy_id": caledarData.policyId ?? "", "timezone": timeZone, "dayoff": "\(caledarData.dayoff ?? false)", "language": Utility.shared.getLanguageCode()]
        parameter = ["user_id":user_id, "booking_type": caledarData.bookingType ?? "","consult_time": caledarData.consultTime ?? "", "offdate": "\(caledarData.offdate ?? [Int]())", "consult_fees": (caledarData.consultFees ?? ""), "policy_id": caledarData.policyId ?? "", "timezone": timeZone, "dayoff": "\(caledarData.dayoff ?? false)", "language": Utility.shared.getLanguageCode(),"timezone_code":timeZone1]
        
        if(monday != "[]")
        {
            parameter.merge(day, uniquingKeysWith: { (_, new) in new })
        }
        if(tuesday != "[]")
        {
            parameter.merge(day2, uniquingKeysWith: { (_, new) in new })
        }
         if(wednesday != "[]")
         {
             parameter.merge(day3, uniquingKeysWith: { (_, new) in new })
         }
        if(thursday != "[]")
         {
             parameter.merge(day4, uniquingKeysWith: { (_, new) in new })
         }
         if(friday != "[]")
         {
             parameter.merge(day5, uniquingKeysWith: { (_, new) in new })
         }
         if(saturday != "[]")
         {
             parameter.merge(day6, uniquingKeysWith: { (_, new) in new })
         }
         if(sunday != "[]")
         {
             parameter.merge(day7, uniquingKeysWith: { (_, new) in new })
         }
        if(monday == "[]")
        {
             holy.add("monday")
        }
        if(tuesday == "[]")
       {
            holy.add("tuesday")
       }
        if(wednesday == "[]")
       {
            holy.add("wednesday")
       }
        if(thursday == "[]")
       {
            holy.add("thursday")
       }
       if(friday == "[]")
       {
            holy.add("friday")
       }
       if(saturday == "[]")
       {
            holy.add("saturday")
       }
       if(sunday == "[]")
       {
            holy.add("sunday")
       }
        if holy.count != 0{
            var holyday = Utility.shared.jsonString(from: holy)
            let leave = ["holiday":holyday]
            parameter.merge(leave, uniquingKeysWith: { (_, new) in new })
        }
    
        ParsingFunction().postDataCall(subURl: SET_CALENDAR_SETTING_API, params: parameter, onSuccess: { (result) in
            let rootclass = UserLoginModel.init(fromJson: result)
            self.setCalenderModel = rootclass
            print(result)
            success(rootclass.status)
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    
    public func validateAmount(amount: String , currencyCode: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["amount": amount, "currency_code": currencyCode, "language": Utility.shared.getLanguageCode()]
    
        ParsingFunction().postValidateAmount(subURl: VALIDATE_AMOUNT, params: parameter, onSuccess: { (result) in
            let rootclass = validateAmountModel.init(fromJson: result)
            self.validateModel = rootclass
            print(result)
            success(rootclass.status)
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    
}
