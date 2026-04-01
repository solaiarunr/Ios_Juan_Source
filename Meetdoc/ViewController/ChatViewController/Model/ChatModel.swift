//
//  ChatModel.swift
//  Meetdoc
//
//  Created by Hitasoft on 12/03/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import SwiftyJSON

class ChatModel {

    var listId : Int!
    var orderId : Int!
    var orderStatus : String!
    var result : [ChatResultModel]!
    var status : Bool!
    var type : String!
    var userId : Int!
    var userName : String!
    var block_id: String!
    var booked_date : String!
    var booked_time: String!
    var hidechat: Bool!
    var deleteStatus: Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        listId = json["list_id"].intValue
        orderId = json["order_id"].intValue
        orderStatus = json["order_status"].stringValue
        result = [ChatResultModel]()
        let resultArray = json["result"].arrayValue
        for resultJson in resultArray{
            let value = ChatResultModel(fromJson: resultJson)
            result.append(value)
        }
        status = json["status"].boolValue
        type = json["type"].stringValue
        userId = json["user_id"].intValue
        block_id = json["block_id"].stringValue
        userName = json["user_name"].stringValue
        booked_date = json["booked_date"].stringValue
        booked_time = json["booked_time"].stringValue
        hidechat = json["hidechat"].boolValue
        deleteStatus = json["delete_status"].boolValue
    }
}
class ChatResultModel {

    var chatId : Int!
    var date : Int!
    var message : String!
    var time : Int!
    var userId : Int!
    var userImage : String!
    var userName : String!
    var audioDuration: String!
    var chatType: String!
    var doctype: String!
    var docname: String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        chatId = json["chat_id"].intValue
        date = json["date"].intValue
        message = json["message"].stringValue
        time = json["time"].intValue
        userId = json["user_id"].intValue
        userImage = json["user_image"].stringValue
        userName = json["user_name"].stringValue
        chatType = json["chat_type"].stringValue
        audioDuration = json["audio_duration"].stringValue
        doctype = json["doctype"].stringValue
        docname = json["docname"].stringValue
    }
}
class SendChatModel {

    var result : ChatResultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        if let resultArray = json["result"].dictionary {
            result = ChatResultModel(fromJson: json["result"])
        }
        status = json["status"].boolValue
    }
}
class SocketChatModel {

    var inquiry: Int!
    var listing: Int!
    var message: String!
    var receiver: Int!
    var sender: Int!
    var chatType: String!
    var audioDuration: String!
    

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        listing = json["listing"].intValue
        inquiry = json["inquiry"].intValue
        message = json["message"].stringValue
        receiver = json["receiver"].intValue
        sender = json["sender"].intValue
        chatType = json["chat_type"].stringValue
        audioDuration = json["audio_duration"].stringValue

    }
}
class BlockModel {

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
