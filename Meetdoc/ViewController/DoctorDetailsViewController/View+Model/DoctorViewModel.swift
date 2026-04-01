//
//  DoctorViewModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 20/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation

class DoctorViewModel {
    
    var doctorModel: DoctorDetailsModel?
    var hospitalModel: HospitalDetailsModel?
    var bookingSlotModel: BookingSlotModel?
    var bookingModel: UserLoginModel?
    var stripeModel: StripeDataModel?

    public func getDoctorData(user_id: String,doctor_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
        
        var parameter: [String: Any] = ["doctor_id": doctor_id, "language": Utility.shared.getLanguageCode()]
        if user_id != "" {
            parameter["user_id"] = user_id
        }
    
        ParsingFunction().postDataCall(subURl: DOCTOR_DETAILS_URL, params: parameter, onSuccess: { (result) in
            let rootclass = DoctorDetailsModel.init(fromJson: result)
            self.doctorModel = rootclass
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func getHospitalData(user_id: String,hospital_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
        
        let parameter: [String: Any] = ["user_id": user_id, "hospital_id": hospital_id, "language": Utility.shared.getLanguageCode()]
    
        ParsingFunction().postDataCall(subURl: HOSPITAL_DETAILS_URL, params: parameter, onSuccess: { (result) in
            let rootclass = HospitalDetailsModel.init(fromJson: result)
            self.hospitalModel = rootclass
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func getSlotData(user_id: String,doctor_id: String, type: String, date: Int, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
//        let date = Date(timeIntervalSince1970: Double(date))
//        let timezoneOffset =  TimeZone.current.secondsFromGMT()
//        let toDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: date)!
//        let localDate = Int(toDate.timeIntervalSince1970 + Double(timezoneOffset))
//        var localTimeZoneIdentifier: String { return TimeZone.current.identifier }
        //MARK: Calender Issue
                print("getslotdate-->\(date)")
                let date = Date(timeIntervalSince1970: Double(date))
                print("afterconvertDate-->\(date)")
                let timezoneOffset =  TimeZone.current.secondsFromGMT()
                print(timezoneOffset)
                
                let toDate = Utility.calendar.date(bySettingHour: 0, minute: 0, second: 0, of: date)!
                print("toDate--> \(toDate)")
                let localDate = Int(toDate.timeIntervalSince1970 + Double(timezoneOffset))
                print("calc\(Double(timezoneOffset))")
                print("date.timeIntervalSince1970-->\(date.timeIntervalSince1970)")
                print("todate.timeIntervalSince197-->\(toDate.timeIntervalSince1970)")
                print("localDate-->\(localDate)")
                
                var localTimeZoneIdentifier: String { return TimeZone.current.identifier }

        let parameter: [String: Any] = ["user_id": user_id, "doctor_id": doctor_id, "type": type, "date": localDate, "language": Utility.shared.getLanguageCode(), "timezone_code": localTimeZoneIdentifier]
            
        ParsingFunction().postDataCall(subURl: GET_SLOT_URL, params: parameter, onSuccess: { (result) in
            let rootclass = BookingSlotModel.init(fromJson: result)
            self.bookingSlotModel = rootclass
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func bookAppointment(user_id: String,doctor_id: String, paytoken: String,illness_id: String, date: Int, time: String, slot_bookingtype: String, booking_type: String, currency: String, grand_total: String,endTime:String, doctor_fees: String, tax: String, sitefees: String, price: String, currencycode: String, convertedcurrencycode: String, paymentprice: String, usercurrencyrate: String, doctorcurrencyrate: String, cancelpercentage: String,  onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
        let tm = "\(TimeZone.autoupdatingCurrent.description)"
               let zone = tm.components(separatedBy: " ")
               let timeZonecode = "\(zone.first ?? "")"
        
//        //MARK: Calender Issue
//        let tm = "\(TimeZone.autoupdatingCurrent.description)"
//                     let zone = tm.components(separatedBy: " ")
//                     let timeZonecode = "\(zone.first ?? "")"
              var secondsFromGMT: Int { return TimeZone.current.secondsFromGMT() }
              let dateval = Date(timeIntervalSince1970: Double(date))
              let timeZone = "+\(secondsFromGMT/3600).\(secondsFromGMT%3600)"
              var currentData = date
              let toArray = endTime.components(separatedBy: ":")
                print("to array-> \(toArray)")
              if (toArray.count) > 1 {
//                  let toDate = Utility.calendar.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: dateval)!
                  let calendar:NSCalendar = NSCalendar.current as NSCalendar
                  calendar.timeZone = TimeZone.current
                             let dayFutureComponents:NSDateComponents = NSDateComponents()
                             dayFutureComponents.day = 1 // aka 1 day
                             let nextDay:NSDate = calendar.date(
                                 byAdding: dayFutureComponents as DateComponents, to: dateval, options: [])! as NSDate
                  
                  let toDate = Utility.calendar.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: endTime == "00:00" ? nextDay as Date : dateval)!
                  print("toDate-->\(toDate)")
                  currentData = Int(toDate.timeIntervalSince1970)
                  
              }
//        var secondsFromGMT: Int { return TimeZone.current.secondsFromGMT() }
//        let dateval = Date(timeIntervalSince1970: Double(date))
//        let timeZone = "+\(secondsFromGMT/3600).\(secondsFromGMT%3600)"
//        var currentData = date
//        let toArray = endTime.components(separatedBy: ":")
//        if (toArray.count) > 1 {
//            let toDate = Utility.calendar.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: dateval)!
//            currentData = Int(toDate.timeIntervalSince1970)
//        }
        /*
        var secondsFromGMT: Int { return TimeZone.current.secondsFromGMT() }
        let dateval = Date(timeIntervalSince1970: Double(date))
        let timeZone = "+\(secondsFromGMT/3600).\(secondsFromGMT%3600)"
        var currentData = date
        let toArray = endTime.components(separatedBy: ":")
        if (toArray.count) > 1 {
            let calendar:NSCalendar = NSCalendar.current as NSCalendar
            let dayFutureComponents:NSDateComponents = NSDateComponents()
            dayFutureComponents.day = 1 // aka 1 day
            let nextDay:NSDate = calendar.date(
                byAdding: dayFutureComponents as DateComponents, to: dateval, options: [])! as NSDate
            let toDate = Calendar.current.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: endTime == "00:00" ? nextDay as Date : dateval)!
//            let toDate = Calendar.current.date(bySettingHour: Int(toArray.first ?? "0") ?? 0, minute: Int(toArray.last ?? "0") ?? 0, second: 0, of: dateval)!
            currentData = Int(toDate.timeIntervalSince1970)
        }
        */
        let parameter: [String: Any] = ["user_id": user_id, "doctor_id": doctor_id, "paytoken": paytoken, "timezone": timeZone, "illness_id": illness_id, "date": date, "time": time, "slot_bookingtype": slot_bookingtype, "booking_type": booking_type, "currency": currency, "grand_total": grand_total, "language": Utility.shared.getLanguageCode(), "appdate": currentData, "doctor_fees": doctor_fees, "tax": tax, "sitefees": sitefees, "price": price, "currencycode": currencycode, "convertedcurrencycode": convertedcurrencycode, "paymentprice": paymentprice, "cancelpercentage": cancelpercentage, "doctorcurrencyrate": doctorcurrencyrate, "usercurrencyrate": usercurrencyrate,"timezone_code": timeZonecode]
    
        ParsingFunction().postDataCall(subURl: BOOKING_APPOINMENT_API, params: parameter, onSuccess: { (result) in
            let rootclass = UserLoginModel.init(fromJson: result)
            self.bookingModel = rootclass
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func paymentAct(user_id: String,doctor_id: String, paytoken: String, booking_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){

        let parameter: [String: Any] = ["user_id": user_id, "doctor_id": doctor_id, "paytoken": paytoken, "language": Utility.shared.getLanguageCode(), "booking_id": booking_id]
    
        ParsingFunction().postDataCall(subURl: PAYMENT_URL, params: parameter, onSuccess: { (result) in
            let rootclass = UserLoginModel.init(fromJson: result)
            self.bookingModel = rootclass
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func getStripeDetails(amount: String,currency: String,user_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        let parameter: [String: Any] = ["amount": amount, "currency":currency, "language": Utility.shared.getLanguageCode()]
        CallParsingFunction().postDataCall(subURl: BALLENCE_SHEET_URL, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = StripeDataModel.init(fromJson: response)
            self.stripeModel = rootClass
             success(rootClass.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
extension Date {
    var millisecondsSince1970:Int64 {
        return Int64((self.timeIntervalSince1970 * 1000.0).rounded())
    }

    init(milliseconds:Int64) {
        self = Date(timeIntervalSince1970: TimeInterval(milliseconds) / 1000)
    }
}

