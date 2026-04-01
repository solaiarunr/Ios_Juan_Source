//
//  Constant.swift
//  Meetdoc
//
//  Created by Hitasoft on 14/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import Foundation
import UIKit
import SwiftyJSON

// GET LANGUAGE
var getLanguage = [String: String]()
var NCTRL = UINavigationController()
var isCalendar = false
var isProfileUpdate = false
var isPayout = false
var hospitalStatus = false
var selectedCurrency = Currencylist()
var frequencyArray = ["once daily", "twice daily", "alternate days", "when the pain is severe", "every fourth hour", "every 12 hours", "every 6 hours"]

var directionArray = ["before breakfast", "after breakfast", "before lunch", "after lunch", "before dinner", "after dinner"]

var stripeURL = ""
var CallType = ""
var ZegoLogin = ""
var payment_type = ""

// ADD Ons
// Banner Add
let IS_GOOGLE_ADSENSE = false
let BANNNER_ID = "ca-app-pub-3940256099942544/2934735716"
