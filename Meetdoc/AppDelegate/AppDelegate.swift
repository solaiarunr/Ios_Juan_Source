//
//  AppDelegate.swift
//  Meetdoc
//
//  Created by BTMani on 21/03/18.
//  Copyright © 2018 BTMani. All rights reserved.
//

import UIKit
import GooglePlaces
import GoogleMaps
//import FBSDKLoginKit
//import FBSDKShareKit
import GoogleSignIn
import FirebaseAuthUI
import FirebasePhoneAuthUI
import Stripe
import SafariServices
import FirebaseMessaging
import SwiftyJSON
import IQKeyboardManagerSwift
import PushKit
import CallKit
//  import GoogleMobileAds
import FirebaseCore
import ZegoExpressEngine
import ZegoUIKitPrebuiltCall      //MARK: ZEGO CALLFUNCTION
import ZegoUIKitSignalingPlugin
import BranchSDK

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    var windowWidth = CGFloat()
    var windowHeight = CGFloat()
    var SearchResultListArray = NSMutableArray()
    var savedPageArray = NSMutableArray()
    var tempDetailsDict = NSMutableDictionary()
    var fbUserDetailDict = NSMutableDictionary()
    var FilterDetailDict = NSMutableDictionary()
    var delegateUserDict  = NSMutableDictionary()
    var InProgressListDict  = NSMutableDictionary()
    var languageDict: [AnyHashable : Any]?
    var bookingResultModel: BookingHistoryResultModel?
    //    var suggestionListDict = NSMutableArray()
    // CALLKIT
    var adminData: AdminDataModel?
    var provider: CXProvider!
    static let providerConfiguration: CXProviderConfiguration = {
        let localizedName = NSLocalizedString("Calling From", comment: APP_NAME)
        let providerConfiguration = CXProviderConfiguration(localizedName: localizedName)
        providerConfiguration.maximumCallsPerCallGroup = 1
        providerConfiguration.supportsVideo = true
        providerConfiguration.supportedHandleTypes = [.phoneNumber]
        return providerConfiguration
    }()
    var baseUUId = UUID()
    var callController = CXCallController()
    var isAlreadyInCall = false
    var callNotifyDict: JSON!
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        //launch delay
        let deviceId = UIDevice.current.identifierForVendor?.uuidString
        print("Device ID : \(deviceId ?? "Unavailable")") // 29E7AF98-BC95-4053-A047-EDFF30E0D6FC
        FirebaseApp.configure()
        initalizeBrachIO(launchOptions: launchOptions)
        
        Thread.sleep(forTimeInterval: 3.0)
        UserDefaults.standard.set(APP_RTC_URL, forKey: "web_rtc_web")
        
        GMSServices.provideAPIKey(GOOGLE_API_KEY)
        GMSPlacesClient.provideAPIKey(GOOGLE_API_KEY)
        
        self.languageAndCurrency()
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.disabledToolbarClasses  = [InviteFriends.self]
        self.registerForPushNotification(application)
        self.voipRegistration()
        Messaging.messaging().delegate = self
        self.checkNetworkStatus()
        Utility.shared.configureLanguage()
        DatePickerData.shared.initDates()
        self.loadAdminData()
        if #available(iOS 13, *) {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithTransparentBackground()
            appearance.backgroundColor = UIColor(named: "HeaderColor")
            UINavigationBar.appearance().isTranslucent = false
            UINavigationBar.appearance().standardAppearance = appearance
            UINavigationBar.appearance().scrollEdgeAppearance = appearance
        }
        
//        for family in UIFont.familyNames.sorted() {
//            let names = UIFont.fontNames(forFamilyName: family)
//            print("Family: \(family) Font names: \(names)")
//        }
        //MARK: Zego Logos
        let appLogPath = (FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).map(\.path).last ?? "") + "/ZegoLogs"
        let logConfig = ZegoLogConfig()
        logConfig.logPath = appLogPath
        //  Set the max file size for a log file.
        logConfig.logSize = 5 * 1024 * 1024
        ZegoExpressEngine.setLogConfig(logConfig)
        
        //        if #available(iOS 15, *) {d
        //            let appearance = UINavigationBarAppearance()
        //            appearance.configureWithTransparentBackground()
        //            //                    appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        //            appearance.backgroundColor = UIColor(named: "BarDarkColor")
        //            if #available(iOS 13.0, *) {
        //                appearance.backgroundColor = UITraitCollection.current.userInterfaceStyle == .dark ? (UIColor(named: "DarkAppColor") ?? .white) : (UIColor(named: "AppColor") ?? .white)
        //            }
        //            UINavigationBar.appearance().isTranslucent = false
        //            UINavigationBar.appearance().standardAppearance = appearance
        //            UINavigationBar.appearance().scrollEdgeAppearance = appearance
        //        }
        
        
        //        GADMobileAds.sharedInstance().start(completionHandler: nil)
        //        self.changeTheme()
        if let url = launchOptions?[.url] as? URL{
            handleUniversalLink(url, isBGState: true)
        }
        return true
    }
    func loadAdminData() {
        IQKeyboardManager.shared.toolbarDoneBarButtonItemText = getLanguage["done"] ?? "done"
        DispatchQueue.main.async {
            //            if (UserDefaultModule.shared.getLoginData().userId ?? "") != "" {
            if (UserDefaultModule.shared.getLoginData().userId ?? "") == "1"{
                let viewModel = SettingViewModel()
                viewModel.getAdminData(user_id: (UserDefaultModule().getCurrentUserID() as String? ?? ""), onSuccess: { (success) in
                    print(success)
                    self.adminData = viewModel.adminData
                }) { (fail) in
                    print(fail)
                }
                //            }
            }else{
                let viewModel = SettingViewModel()
                viewModel.getAdminData(user_id: (UserDefaultModule().getCurrentUserID() as String? ?? ""), onSuccess: { (success) in
                    print(success)
                    self.adminData = viewModel.adminData
                    self.callinit()
                    //self.adminData = viewModel.adminData
                }) { (fail) in
                    print(fail)
                }
            }
        }
    }
    func changeTheme() {
        if #available(iOS 13.0, *) {
            let theme = UserDefaultModule.shared.getAppTheme()
            if  theme.lowercased() == "light"{
                window!.overrideUserInterfaceStyle = .light
            }
            else if theme.lowercased() == "dark"{
                window!.overrideUserInterfaceStyle = .dark
            }
            else {
                if UITraitCollection.current.userInterfaceStyle == .light {
                    window!.overrideUserInterfaceStyle = .light
                }
                else{
                    window!.overrideUserInterfaceStyle = .dark
                }
            }
        } else {
            // Fallback on earlier versions
        }
        
    }
    func checkTheme() -> String{
        if #available(iOS 13.0, *) {
            let theme = UserDefaultModule.shared.getAppTheme()
            if  theme.lowercased() != "light" || theme.lowercased() != "dark"{
                if UITraitCollection.current.userInterfaceStyle == .light {
                    return "light"
                }
                else{
                    return "dark"
                }
            }
            else {
                return theme
            }
        }
        else {
            return "light"
        }
        
    }
    //MARK: ZEGO LOGINFUNCTION
    func callinit(){
        var callType = ""
        callType = CallType
        print("Admin_CallType:\(CallType)")
        
        if callType == "zegocloud"{
            if UserDefaultModule.shared.getLoginData().userId != "1" && UserDefaults.standard.value(forKey: "zego_appId") as? UInt32 != nil && UserDefaultModule.shared.getLoginData().userId != "" {
                ZegoLogin = "true"
                let appID: UInt32 = UserDefaults.standard.value(forKey: "zego_appId") as! UInt32
                let appSign: String = UserDefaults.standard.value(forKey: "zego_appSignin") as! String
                
                print("ZEGOAPPID:\(UserDefaults.standard.value(forKey: "zego_appId") as! UInt32)")
                print("ZEGOAPPSIGNIN:\(UserDefaults.standard.value(forKey: "zego_appSignin") as! String)")
                print("ZEGOAPPRESOURCEID:\(UserDefaults.standard.value(forKey: "zego_resourceID") as! String)")
                
                let config: ZegoUIKitPrebuiltCallInvitationConfig = ZegoUIKitPrebuiltCallInvitationConfig(notifyWhenAppRunningInBackgroundOrQuit: true, isSandboxEnvironment: false)
                
                var userName = String()
                if UserDefaultModule.shared.getLoginData().type == "doctor"{
                    userName = "Dr.\(UserDefaultModule.shared.getLoginData().firstName ?? "")"
                }else{
                    userName = UserDefaultModule.shared.getLoginData().firstName ?? ""
                }
                let selfUserID: String = UserDefaultModule.shared.getLoginData().userId ?? ""
                ZegoUIKitPrebuiltCallInvitationService.shared.initWithAppID(appID, appSign: appSign, userID: selfUserID, userName: userName, config: config)
            }else{
                ZegoLogin = "false"
            }
        }
    }
    //MARK: Register for push notification
    func registerForPushNotification(_ application: UIApplication)  {
        if #available(iOS 10.0, *) {
            // For iOS 10 display notification (sent via APNS)
            UNUserNotificationCenter.current().delegate = self
            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            UNUserNotificationCenter.current().requestAuthorization(
                options: authOptions,
                completionHandler: {_, _ in })
        } else {
            let settings: UIUserNotificationSettings =
            UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings)
        }
        application.registerForRemoteNotifications()
    }
    // Register for VoIP notifications
    func voipRegistration() {
        
        // Create a push registry object
        let mainQueue = DispatchQueue.main
        let voipRegistry: PKPushRegistry = PKPushRegistry(queue: mainQueue)
        voipRegistry.delegate = self
        voipRegistry.desiredPushTypes = [PKPushType.voIP]
        self.setCallKit()
    }
    func setCallKit() {
        // Create the provider and attach the custom delegate object
        // used by the app to respond to updates.
        self.provider = CXProvider(configuration: type(of: self).providerConfiguration)
        self.provider.setDelegate(self, queue: nil)
    }
    func checkNetworkStatus() {
        do {
            try Network.reachability = Reachability(hostname: webURL)
        }
        catch {
            switch error as? Network.Error {
            case let .failedToCreateWith(hostname)?:
                print("Network error:\nFailed to create reachability object With host named:", hostname)
            case let .failedToInitializeWith(address)?:
                print("Network error:\nFailed to initialize reachability object With address:", address)
            case .failedToSetCallout?:
                print("Network error:\nFailed to set callout")
            case .failedToSetDispatchQueue?:
                print("Network error:\nFailed to set DispatchQueue")
            case .none:
                print(error)
            }
        }
    }
    func languageAndCurrency(doctorID: String? = nil){
        
        if (UserDefaultModule().getAppLanguage().isEmpty)
        {
            self.setLanguage(languageName: DEFAULT_LANGUAGE, doctorID: doctorID)
        }
        else{
            let language = UserDefaultModule().getAppLanguage()
            self.setLanguage(languageName: language, doctorID: doctorID)
        }
    }
    func setAppLanguage(_ vc: UIViewController){
        UserDefaultModule().setAppLanguage(language: UserDefaultModule().getAppLanguage())
        setInitialViewController(initialView: vc)
    }
    func setLanguage(languageName: String, doctorID: String? = nil){
        UserDefaultModule().setAppLanguage(language: languageName)
        Utility.shared.configureLanguage()
        window = UIWindow(frame: UIScreen.main.bounds)
        windowWidth = (window?.frame.size.width)!
        windowHeight = (window?.frame.size.height)!
        print(windowWidth)
        if (UserDefaultModule().getCurrentUserID() != nil){
            SwiftGoogleTranslate.shared.selectdLanguage = UserDefaultModule.shared.getChatLanguage()
            if (UserDefaultModule.shared.getLoginData().type ?? "").lowercased() == "doctor" {
                setInitialViewController(initialView: DoctorTabViewController())
            }
            else {
                if let doctor_id = doctorID{
                    DispatchQueue.main.asyncAfter(deadline: .now()+1.2){ [weak self] in
                        self?.navigateToProfileDetails(profileID: doctor_id, isBGState: false)
                    }
                }
                self.setInitialViewController(initialView: UserTabbarController())
            }
        }
        else{
            setInitialViewController(initialView: UserTabbarController())
        }
        performSelector(inBackground: #selector(self.getUserProfileData), with: nil)
    }
    
    func setInitialViewController(initialView: UIViewController)
    {
        window = UIWindow(frame: UIScreen.main.bounds)
        let homeViewController = initialView
        NCTRL = UINavigationController(rootViewController: homeViewController)
        NCTRL.navigationBar.barStyle = .default
        NCTRL.navigationBar.barTintColor = UIColor(named: "AppColor") ?? .white
        window!.rootViewController = NCTRL
        window!.makeKeyAndVisible()
        self.changeTheme()
    }
    
    func application(_ application: UIApplication, open url: URL, sourceApplication: String?, annotation: Any)-> Bool{
        /*if ApplicationDelegate.shared.application(application, open: url, sourceApplication: sourceApplication, annotation: annotation){
            return true
        }
        else*/ if ((GIDSignIn.sharedInstance.handle(url))){
            return true
        }
        return false
    }
    
    func applicationWillResignActive(_ application: UIApplication) {
        self.callinit()
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        self.callinit()
        print("BACKGROUND")
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
        self.callinit()
        print("FOREGROUND")
        //        SocketClass.sharedInstance.connect()
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        //        self.callinit()
        print("BECOMEACTIVE")
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }
    
    func applicationWillTerminate(_ application: UIApplication) {
        self.callinit()
        print("TERMINATE")
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }
    
    @objc func getUserProfileData()
    {
        if (UserDefaultModule().getCurrentUserID() != nil){
            let requestDict = NSMutableDictionary.init()
            requestDict.setValue(UserDefaultModule().getCurrentUserID(), forKey: "user_id")
            
            let getsearchData = CallParsingFunction()
            getsearchData.getUserProfileDetails(user_id: (UserDefaultModule().getCurrentUserID() as String? ?? ""), onSuccess:{
                response in
                print(response)
                self.delegateUserDict.removeAllObjects()
                if response.object(forKey: "result") != nil {
                    self.delegateUserDict.addEntries(from: response.object(forKey: "result") as! [AnyHashable : Any])
                    print(self.delegateUserDict)
                }
                else {
                    let alertController = UIAlertController(title: "Consultas", message: response.object(forKey: "message") as? String ?? "", preferredStyle: .actionSheet)
                    let okAction = UIAlertAction(title: getLanguage["OK"] ?? "", style: UIAlertAction.Style.default) {
                        UIAlertAction in
                        NSLog("OK Pressed")
                        self.setInitialViewController(initialView: UserSigninViewController())
                    }
                    
                    alertController.addAction(okAction)
                    self.window?.rootViewController?.present(alertController, animated: true, completion: nil)
                }
            }, onFailure: {errorResponse in
                //            Utility().stopAnimation(viewController: self)
                print(errorResponse ?? "Error")
            })
        }
    }
    
}

extension AppDelegate: UNUserNotificationCenterDelegate,MessagingDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let jsonDict = JSON(response.notification.request.content.userInfo)
        print("newone>>\(jsonDict)")
        //        let type = jsonDict["gcm.notification.type"].stringValue
        
        //        let notificationData = JSON(userInfo)
        print(" NOTIFICATION \(jsonDict["gcm.notification.message"].stringValue)")
        print(" NOTIFICATION1 \(jsonDict["gcm.message"].stringValue)")
        print(" NOTIFICATION2 \(jsonDict["message"].stringValue)")
        
        if let message = self.stringToJSON(jStr: jsonDict["message"].stringValue) {
            if message["type"].stringValue == "request" {
                let pageObj = BookingDetailsViewController()
                pageObj.isForCall = true
                pageObj.type = (UserDefaultModule.shared.getLoginData().type ?? "").lowercased()
                pageObj.booking_id = message["booking_id"].stringValue
                setInitialViewController(initialView: pageObj)
            }
            else {
                if message["type"].stringValue == "chat"{
                    let pageObj = ChatViewController()
                    pageObj.isFromPushNotification = true
                    pageObj.id = message["id"].stringValue
                    setInitialViewController(initialView: pageObj)
                }
                else if message["type"].stringValue == "review"{
                    let pageObj = ReviewPage()
                    setInitialViewController(initialView: pageObj)
                }
                else if message["type"].stringValue.lowercased() == "accepted" || message["type"].stringValue.lowercased() == "cancelled" || message["type"].stringValue.lowercased() == "refunded" || message["type"].stringValue.lowercased() == "declined" || message["type"].stringValue.lowercased() == "paid" || message["type"].stringValue.lowercased() == "completed" || message["type"].stringValue.lowercased() == "request" || message["type"].stringValue.lowercased() == "pending" || message["type"].stringValue.lowercased() == "reservation" || message["type"].stringValue == "adminpayment" {
                    let pageObj = BookingDetailsViewController()
                    pageObj.type = (UserDefaultModule.shared.getLoginData().type ?? "").lowercased()
                    pageObj.isForCall = true
                    pageObj.booking_id = message["id"].stringValue
                    setInitialViewController(initialView: pageObj)
                }
                else if message["type"].stringValue == "stripeconnect"{
                    self.setInitialViewController(initialView: DoctorTabViewController())
                }
                else {
                    let pageNaviObj = NotificationPage()
                    pageNaviObj.isFromAppdelegate = true
                    setInitialViewController(initialView: pageNaviObj)
                }
            }
        }
    }
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
//        Messaging.messaging().setAPNSToken(deviceToken, type: .sandbox)
//        Auth.auth().setAPNSToken(deviceToken, type: AuthAPNSTokenType.sandbox)
        //
        #if DEBUG
        Messaging.messaging().setAPNSToken(deviceToken, type: .sandbox)
        Auth.auth().setAPNSToken(deviceToken, type: AuthAPNSTokenType.sandbox)
        #else
        Messaging.messaging().setAPNSToken(deviceToken, type: .prod)
        Auth.auth().setAPNSToken(deviceToken, type: AuthAPNSTokenType.prod)
        #endif
        ZegoUIKitPrebuiltCallInvitationService.setRemoteNotificationsDeviceToken(deviceToken)
    }
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("Firebase Token: \(fcmToken)")
        UserDefaultModule.shared.setFCMToken(fcm_token: (fcmToken ?? ""))
        // register token for pushnotification
        if UserDefaultModule.shared.getFCMToken() != nil && (UserDefaultModule().getCurrentUserID() != nil) {
            Utility.shared.registerPushServices()
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        print("Rockiee\(notification.request.content.userInfo)")
        let notificationData = JSON(notification.request.content.userInfo)
        print(" NOTIFICATION \(notificationData)")
        let jsonData = notificationData["message"].stringValue
        if let message = self.stringToJSON(jStr: jsonData) {
            if (UIApplication.shared.keyWindow?.rootViewController as? UITabBarController) != nil {
            } else if let navigationCtrl = UIApplication.shared.keyWindow?.rootViewController as? UINavigationController {
                if let currentVC = navigationCtrl.visibleViewController as? ChatViewController {
                    if currentVC.id == (message["id"].stringValue) {
                    }
                    else {
                        completionHandler(.alert)
                    }
                }
                else {
                    completionHandler(.alert)
                }
            }
        }
    }
    
    func stringToJSON(jStr: String) -> JSON? {
        let data = Data(jStr.utf8)
        
        do {
            // make sure this JSON is in the format we expect
            if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                // try to read out a string array
                return JSON(json)
            }
        } catch let error as NSError {
            print("Failed to load: \(error.localizedDescription)")
        }
        return nil
    }
}
//MARK: - PKPushRegistryDelegate
extension AppDelegate : PKPushRegistryDelegate {
    
    // Handle updated push credentials
    func pushRegistry(_ registry: PKPushRegistry, didUpdate credentials: PKPushCredentials, for type: PKPushType) {
        print(credentials.token)
        //         let deviceToken = credentials.token.map { String(format: "%02x", $0) }.joined()
        let deviceToken = credentials.token.hexString
        print("PUSH KIT TOKEN \(deviceToken)")
        UserDefaultModule.shared.setPushToken(fcm_token: deviceToken)
        if ( UserDefaultModule.shared.getFCMToken() != nil && UserDefaultModule.shared.getPushToken() != nil) {
            Utility.shared.registerPushServices()
        }
    }
    
    func pushRegistry(_ registry: PKPushRegistry, didInvalidatePushTokenFor type: PKPushType) {
        print("pushRegistry:didInvalidatePushTokenForType:")
    }
    func pushRegistry(_ registry: PKPushRegistry,
                      didReceiveIncomingPushWith payload: PKPushPayload,
                      for type: PKPushType,
                      completion: @escaping () -> Void) {
        if type == .voIP {
            print("PUSHKIT NOTIFICATION \(payload.dictionaryPayload)")
            let jsonDict = JSON(payload.dictionaryPayload)
            self.callNotifyDict = jsonDict
            if jsonDict["aps","type"].stringValue == "call" {
                print("12..->")
                self.baseUUId = UUID()
                let update = CXCallUpdate()
                update.remoteHandle = CXHandle(type: .generic, value: "Consultas")
                update.hasVideo = true
                isAlreadyInCall = true
                provider.reportNewIncomingCall(with: baseUUId, update: update, completion: { error in })
                let keyWindow = UIApplication.shared.windows.filter {$0.isKeyWindow}.first
                print("hello")
                if var topController = keyWindow?.rootViewController {
                    while let presentedViewController = topController.presentedViewController {
                        topController = presentedViewController
                        if topController.isKind(of: CallViewController.self) {
                            self.endCall()
                        }
                    }
                }
            }
            else {
                self.endCall()
                print("13..->")
                if (window?.rootViewController?.isKind(of: CallViewController.self))! {
                    window?.rootViewController?.dismiss(animated: true, completion: nil)
                    print("hdsfsdfsd")
                    self.window?.rootViewController?.view.makeToast("Call declined")
                }
                else {
                    let keyWindow = UIApplication.shared.windows.filter {$0.isKeyWindow}.first
                    print("hello")
                    
                    if var topController = keyWindow?.rootViewController {
                        while let presentedViewController = topController.presentedViewController {
                            topController = presentedViewController
                            if topController.isKind(of: CallViewController.self) {
                                let viewController = topController as! CallViewController
                                viewController.av_Player.stop()
                                window?.rootViewController?.dismiss(animated: true, completion: nil)
                            }
                        }
                    }
                }
            }
        }
    }
    func endCall() {
        let endCallAction = CXEndCallAction(call:baseUUId)
        let transaction = CXTransaction(action: endCallAction)
        //        let viewModel = CallViewModel()
        callController.request(transaction) { error in
            if error == nil {
                self.provider.reportCall(with: self.baseUUId, endedAt: Date(), reason: .remoteEnded)
                return
            }
            else {
                
            }
        }
        self.isAlreadyInCall = false
    }
    
}
extension AppDelegate: CXProviderDelegate {
    func providerDidReset(_ provider: CXProvider) {
    }
    
    func provider(_ provider: CXProvider, perform action: CXAnswerCallAction) {
        action.fulfill()
        do {
            
            //            try AVAudioSession.sharedInstance().setCategory(.playAndRecord, mode: .default)
            //            if cameraAuthorizationStatus != .authorized {
//            let session = AVAudioSession.sharedInstance()
//            try session.setCategory(.playAndRecord, mode: .default, options: [.allowBluetooth, .allowBluetoothA2DP, .allowAirPlay])
            UserDefaults.standard.set(APP_RTC_URL, forKey: "web_rtc_web")
            print("11..->")
            let pageobj = CallViewController()
            pageobj.senderFlag = false
            pageobj.chatData = BookingHistoryResultModel(chatId: self.callNotifyDict["aps","id"].stringValue, userName: self.callNotifyDict["aps","user_name"].stringValue, userImage: "")
            pageobj.receiverId =  self.callNotifyDict["aps","senderId"].stringValue
            pageobj.room_id = self.callNotifyDict["aps","room_id"].stringValue
            pageobj.senderFlag = false
            pageobj.viewType = "2"
            pageobj.call_type = "video"
            pageobj.modalPresentationStyle = .fullScreen
            self.window!.makeKeyAndVisible()
            self.window?.rootViewController?.present(pageobj, animated: true, completion: nil)
        } catch {
            
        }
    }
    
    func provider(_ provider: CXProvider, perform action: CXEndCallAction) {
        action.fulfill()
        if self.isAlreadyInCall {
            self.isAlreadyInCall = false
            let viewModel = CallViewModel()
            viewModel.endCall(sender_id: self.callNotifyDict["aps","receiverId"].stringValue, receiver_id: self.callNotifyDict["aps","senderId"].stringValue, room_id: callNotifyDict["aps","room_id"].stringValue, type: "", trigger_type: "call", chat_id: callNotifyDict["aps","room_id"].stringValue)
            self.window?.rootViewController?.view.makeToast("Call declined")
        }
    }
    
    //       func pushRegistry(_ registry: PKPushRegistry, didReceiveIncomingPushWith payload: PKPushPayload, for type: PKPushType, completion: @escaping () -> Void) {
    //           let config = CXProviderConfiguration(localizedName: "My App")
    //           config.iconTemplateImageData = UIImagePNGRepresentation(UIImage(named: "pizza")!)
    //           config.ringtoneSound = "ringtone.caf"
    //           config.includesCallsInRecents = false;
    //           config.supportsVideo = true;
    //           let provider = CXProvider(configuration: config)
    //           provider.setDelegate(self, queue: nil)
    //       }
    
    
}
extension SFSafariViewController {
    override open var modalPresentationStyle: UIModalPresentationStyle {
        get { return .fullScreen}
        set { super.modalPresentationStyle = newValue }
    }
}
extension Data {
    var hexString: String {
        let hexString = map { String(format: "%02.2hhx", $0) }.joined()
        return hexString
    }
}

extension AppDelegate: ZegoUIKitPrebuiltCallInvitationServiceDelegate, UITextFieldDelegate, ZegoSendCallInvitationButtonDelegate {
    
    func onPressed(_ errorCode: Int, errorMessage: String?, errorInvitees: [ZegoUIKitPrebuiltCall.ZegoCallUser]?) {
        var toastMessage: String?
        if errorCode != 0 {
            toastMessage = String(format: "Failed to send a call invitation. code: %d,message:%@",errorCode, errorMessage ?? "")
            //      self.view.makeToast(toastMessage, duration: 2.0, position: .center)
        } else {
            let errorInvitees: [ZegoCallUser]? = errorInvitees
            guard let errorInvitees = errorInvitees else { return }
            var errorUsers: String = ""
            var index: Int = 0
            for user in errorInvitees {
                if index > 4 {
                    errorUsers.append(contentsOf: "...")
                    break
                }
                if index == 0 {
                    errorUsers.append(contentsOf: String(format: "%@", user.id ?? ""))
                } else {
                    errorUsers.append(contentsOf: String(format: ",%@", user.id ?? ""))
                }
                index = index + 1
            }
            toastMessage = String(format: "User doesn't exist or is offline: %@", errorUsers)
            if errorInvitees.count > 0 {
                getCurrentViewController()?.view.makeToast(toastMessage, duration: 2.0, position: .center)
            }
        }
    }
    
    //MARK: -ZegoUIKitPrebuiltCallInvitationServiceDelegate
    func requireConfig(_ data: ZegoCallInvitationData) -> ZegoUIKitPrebuiltCallConfig {
        if data.type == .voiceCall {
            if data.invitees?.count ?? 0 > 1 {
                let config = ZegoUIKitPrebuiltCallConfig.groupVoiceCall()
                config.topMenuBarConfig.isVisible = true
                config.topMenuBarConfig.buttons = [.minimizingButton]
                return config
            } else {
                let config = ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall()
                config.topMenuBarConfig.isVisible = true
                config.topMenuBarConfig.buttons = [.minimizingButton]
                return config
            }
        } else {
            if data.invitees?.count ?? 0 > 1 {
                let config = ZegoUIKitPrebuiltCallConfig.groupVideoCall()
                config.topMenuBarConfig.isVisible = true
                config.topMenuBarConfig.buttons = [.minimizingButton]
                return config
            } else {
                let config = ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
                config.topMenuBarConfig.isVisible = true
                config.topMenuBarConfig.buttons = [.minimizingButton]
                return config
            }
        }
    }
    
    func onIncomingCallDeclineButtonPressed() {
        
    }
    func onIncomingCallAcceptButtonPressed() {
        
    }
    func onOutgoingCallCancelButtonPressed() {
        print("TESTING:\(self.bookingResultModel?.bookingId ?? "")")
    }
    
    func onIncomingCallReceived(_ callID: String, caller: ZegoCallUser, callType: ZegoCallType, callees: [ZegoCallUser]?) {
        print("TESTING:\(self.bookingResultModel?.bookingId ?? "")")
    }
    func onIncomingCallCanceled(_ callID: String, caller: ZegoCallUser) {
        
    }
    func onOutgoingCallAccepted(_ callID: String, callee: ZegoCallUser) {
        
    }
    func onOutgoingCallRejectedCauseBusy(_ callID: String, callee: ZegoCallUser) {
        
    }
    func onOutgoingCallDeclined(_ callID: String, callee: ZegoCallUser) {
        
    }
    func onIncomingCallTimeout(_ callID: String,  caller: ZegoCallUser){
        
    }
    func onOutgoingCallTimeout(_ callID: String, callees: [ZegoCallUser]) {
        
    }
    
    func getCurrentViewController() -> (UIViewController?) {
        var window = UIApplication.shared.keyWindow
        if window?.windowLevel != UIWindow.Level.normal{
            let windows = UIApplication.shared.windows
            for  windowTemp in windows{
                if windowTemp.windowLevel == UIWindow.Level.normal{
                    window = windowTemp
                    break
                }
            }
        }
        let vc = window?.rootViewController
        return currentViewController(vc)
    }
    
    func currentViewController(_ vc :UIViewController?) -> UIViewController? {
        if vc == nil {
            return nil
        }
        if let presentVC = vc?.presentedViewController {
            return currentViewController(presentVC)
        }
        else if let tabVC = vc as? UITabBarController {
            if let selectVC = tabVC.selectedViewController {
                return currentViewController(selectVC)
            }
            return nil
        }
        else if let naiVC = vc as? UINavigationController {
            return currentViewController(naiVC.visibleViewController)
        }
        else {
            return vc
        }
    }
}


extension AppDelegate{
    
    func application(_ application: UIApplication, continue userActivity: NSUserActivity, restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
        debugPrint("userActivity : \(userActivity.activityType)")
        Branch.getInstance().continue(userActivity)
        if userActivity.activityType == NSUserActivityTypeBrowsingWeb {
            guard let url = userActivity.webpageURL else { return false }
            handleUniversalLink(url)
        }
        return true
    }
    
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        handleUniversalLink(url, isBGState: true)
        Branch.getInstance().application(app, open: url, options: options)
        return true
    }

    private func handleUniversalLink(_ url: URL, isBGState: Bool = false) {
        let path = url.path
        
        debugPrint("url scheme : \(url.scheme ?? "")")
        debugPrint("url path : \(url.path)")
        let queryItems = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems
        
        debugPrint("queryItems : \(String(describing: queryItems))")


        if path.starts(with: "/consultas/profiledetails/") {
            let profileID = path.replacingOccurrences(of: "/consultas/profiledetails/", with: "")
            navigateToProfileDetails(profileID: profileID, isBGState: isBGState)
        }
    }

    private func navigateToProfileDetails(profileID: String, isBGState: Bool = false) {
        debugPrint("Navigating to profile with ID: \(profileID)")
        if isBGState{
            handleDoctorProfile(profileID)
        }else{
            handleNavigationForDoctor(profileID)
        }
    }
    
    // this is for application is in terminate state
    private func handleDoctorProfile(_ profileID: String){
        /*guard profileID != (UserDefaultModule.shared.getCurrentUserID() as? String ?? "") else{
            debugPrint("Same USER id detected")
            return
        }*/
        let isDoctor = UserDefaultModule.shared.getLoginData().type == "doctor"
        guard !isDoctor else{
            debugPrint("Doctor can't see other doctor")
            UIAlertController.showCustomAlert(on: window?.rootViewController ?? UIViewController(), title: "", message: "Please login patient account to view the doctor profile", continueTitle: "OK", cancelTitle: "") {}
            return
        }
        if let rootViewController = window?.rootViewController as? UITabBarController {
            rootViewController.selectedIndex = 0

            if let navController = rootViewController.selectedViewController as? UINavigationController {
                let doctorDetailsVC = DoctorDetailsViewController()
                doctorDetailsVC.doctorID = profileID
                doctorDetailsVC.deepLink_type = .dynamicLink
                navController.pushViewController(doctorDetailsVC, animated: true)
            }
        }
    }
    
    // this is for application is in active, inactive, background state
    private func handleNavigationForDoctor(_ profileID: String){
        guard let window = window, let navigationController = window.rootViewController as? UINavigationController else{
            return
        }
        /*guard profileID != (UserDefaultModule.shared.getCurrentUserID() as? String ?? "") else{
            debugPrint("Same USER id detected")
            return
        }*/
        let isDoctor = UserDefaultModule.shared.getLoginData().type == "doctor"
        guard !isDoctor else{
            debugPrint("Doctor can't see other doctor")
            UIAlertController.showCustomAlert(on: navigationController, title: "", message: "Please login patient account to view the doctor profile", continueTitle: "OK", cancelTitle: "") {}
            return
        }
        let window_ = UIApplication.shared.windows.first { $0.isKeyWindow }
        if let visibleVC = window_?.visibleViewController(), let doctorVC = visibleVC as? DoctorDetailsViewController{
            doctorVC.doctorID = profileID
            doctorVC.deepLink_type = .dynamicLink
            doctorVC.loadData()
        }else{
            let pageObj = DoctorDetailsViewController()
            pageObj.doctorID = profileID
            pageObj.deepLink_type = .dynamicLink
            navigationController.pushViewController(pageObj, animated: true)
        }
    }

}

extension AppDelegate{
    func initalizeBrachIO(launchOptions: [UIApplication.LaunchOptionsKey: Any]?){
        let branch = Branch.getInstance()
        branch.initSession(launchOptions: launchOptions) { [weak self] params, error in
            if let error = error {
                debugPrint("Branch error: \(error.localizedDescription)")
                return
            }
            debugPrint("params : \(String(describing: params))")
            if let params = params as? [String: AnyObject]{
                if /*let profile_type = params["type"] as? String, profile_type == "doctorProfile",*/ let profileID = params["profile_id"] as? String {
                    debugPrint("profileID : \(profileID)")
                    self?.navigateToProfileDetails(profileID: profileID)
                }else if let urlString = params["+non_branch_link"] as? String,let url = URL(string: urlString),let components = URLComponents(url: url, resolvingAgainstBaseURL: false) {
                    
                    // Extract query items from the URL
                    if let queryItems = components.queryItems {
                        for item in queryItems {
                            if item.name == "profile_id" {
                                if let profileId = item.value {
                                    debugPrint("Profile ID: \(profileId)")
                                    self?.navigateToProfileDetails(profileID: profileId)
                                    break
                                }
                            }
                        }
                    }
                }
            }else{
                debugPrint("No Branch params received.")
            }
        }
    }
}

extension UIWindow {
    func visibleViewController(_ viewController: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let navigationController = viewController as? UINavigationController {
            return visibleViewController(navigationController.visibleViewController)
        }
        if let tabBarController = viewController as? UITabBarController {
            return visibleViewController(tabBarController.selectedViewController)
        }
        if let presentedViewController = viewController?.presentedViewController {
            return visibleViewController(presentedViewController)
        }
        return viewController
    }
}

extension UIAlertController {
    static func showCustomAlert(on viewController: UIViewController,
                                title: String?,
                                message: String?,
                                continueTitle: String,
                                cancelTitle: String,
                                continueHandler: @escaping () -> Void,
                                cancelHandler: (() -> Void)? = nil) {
        
        // Create the alert controller
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        /*// Customize the title attributes
        let titleAttributedString = NSAttributedString(string: title ?? "", attributes: [
            NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 18),
            NSAttributedString.Key.foregroundColor: UIColor.systemPink
        ])
        alertController.setValue(titleAttributedString, forKey: "attributedTitle")
        
        // Customize the message attributes
        let messageAttributedString = NSAttributedString(string: message ?? "", attributes: [
            NSAttributedString.Key.font: UIFont.systemFont(ofSize: 16),
            NSAttributedString.Key.foregroundColor: UIColor.darkGray
        ])
        alertController.setValue(messageAttributedString, forKey: "attributedMessage")*/
        
        // Continue action
        let continueAction = UIAlertAction(title: continueTitle, style: .default) { _ in
            continueHandler()
        }
        alertController.addAction(continueAction)
        
        // Cancel action
        let _ = UIAlertAction(title: cancelTitle, style: .cancel) { _ in
            cancelHandler?()
        }
        //alertController.addAction(cancelAction)
        
        // Present the alert
        viewController.present(alertController, animated: true, completion: nil)
    }
}
