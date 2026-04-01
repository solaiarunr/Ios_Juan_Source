//
//  HostListViewModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 04/02/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation

class BookingHistoryViewModel {
    
    var historyModel: BookingHistoryModel?
    var actionModel: UserLoginModel?

    public func viewList(user_id: String,type: String, booking_type:String, offset: String, limit: String , onSuccess success: @escaping (String) -> Void, onFailure failure: @escaping (String) -> Void){
        
        let tm = "\(TimeZone.autoupdatingCurrent.description)"          //MARK: TimeZone Issue Fixes
               let zone = tm.components(separatedBy: " ")
               let timeZone = "\(zone.first ?? "")"
        
        let currentTimeZone = TimeZone.current
        print("Current Time Zone: \(currentTimeZone.identifier)")

        
        let parameter: [String: Any] = ["user_id":user_id, "type": type, "booking_type": booking_type,"offset":offset, "limit":limit, "language": Utility.shared.getLanguageCode(),"timezone_code":currentTimeZone.identifier]
        ParsingFunction().postDataCall(subURl: getBookingURL, params: parameter, onSuccess: { (result) in
            let rootclass = BookingHistoryModel.init(fromJson: result)
            self.historyModel = rootclass
            print(result)
            success("Success")
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func viewBookingDetails(user_id: String,type: String, booking_id:String , onSuccess success: @escaping (String) -> Void, onFailure failure: @escaping (String) -> Void){
        let tm = "\(TimeZone.autoupdatingCurrent.description)"          //MARK: TimeZone Issue Fixes
               let zone = tm.components(separatedBy: " ")
               let timeZone = "\(zone.first ?? "")"
        
        let currentTimeZone = TimeZone.current
        print("Current Time Zone: \(currentTimeZone.identifier)")
        
        let parameter: [String: Any] = ["user_id":user_id, "type": type, "booking_id": booking_id, "language": Utility.shared.getLanguageCode(),"timezone_code":currentTimeZone.identifier]
        ParsingFunction().postDataCall(subURl: GET_BOOKING_DETAILS, params: parameter, onSuccess: { (result) in
            let rootclass = BookingHistoryModel.init(fromJson: result)
            self.historyModel = rootclass
            print(result)
            success("Success")
            
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
    public func CancelBooking(user_id: String,type: String, booking_id:String, status: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void){
        let parameter: [String: Any] = ["user_id":user_id, "type": type, "booking_id": booking_id, "language": Utility.shared.getLanguageCode(), "status": status]
        ParsingFunction().postDataCall(subURl: CANCEL_BOOKING_API, params: parameter, onSuccess: { (result) in
            let rootclass = UserLoginModel.init(fromJson: result)
            self.actionModel = rootclass
            print(result)
            success(rootclass.status)
        }) { (error) in
            print(error?.localizedDescription ?? "")
            failure(error?.localizedDescription ?? "")
        }
    }
}
