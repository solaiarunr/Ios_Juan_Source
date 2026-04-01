//
//  Config.swift
//  Meetdoc
//
//  Created by BTMani on 22/03/18.
//  Copyright © 2018 BTMani. All rights reserved.
//

import UIKit
import Foundation
//com.app.consultas

var REST_AUTH: [String : String] = ["api_username": "MeetDoc", "api_password": "0RWK9XM8"]

let APP_NAME = "Consultas"

let webURL = "https://www.consultas.com/"
let siteurl = "https://www.consultas.com/api/"
let ImageURL = "https://www.consultas.com/imageuploadapi.php"
let socketurl = "https://www.consultas.com:8087"
let APP_RTC_URL = "http://app.consultas.com:8080"



#if DEBUG
let DEVICE_MODE = "0"
#else
let DEVICE_MODE = "1"
#endif


//MARK: Google API
var GOOGLE_API_KEY = "AIzaSyA7vk--RycatrUrG9XxME_WHge9b42Yxk4"
let GOOGLE_CLIENT_KEY = "882808716468-0dbsib8i7ss5skov7c2igqlpqllqv2mc.apps.googleusercontent.com"

//MARK: Default Language
let DEFAULT_LANGUAGE = "English"

let home_Page_URL = "home"
let API_CHANGE_USERIMAGE = "changeuserimage"
let social_login_URL = "sociallogin"
let Get_Message_URL = "getmessages"
let Get_TRIPS_URL = "gettrips"
let Get_saved_lists = "getlikes"
let LIKE_URL = "sendlike"
let Get_user_notification = "getnotifications"
let Get_wish_list_listings = "getwishlistlisting"
let Get_search = "search"
let Get_profile = "profile"
let Edit_profile = "editprofile"
let Edit_stripe = "managedocstripedetails"
let Get_admin_datas = "adminlistingproperties"
let Get_language_datas = "getlanguages"
let Get_specialities_datas = "getspecialitylist"
let Get_hospital_datas = "gethospital"
let Add_hospital_datas = "addhospital"
let Get_Insurance_datas = "getinsurancelist"
let Get_illness_datas = "getillnesslist"
let UPLOAD_DOC = "imageuploadapi"
let Help_URL = "help"
let Invite_URL = "sendinvitefriends"
let Admin_URL = "admindata"
let Login_URL = "login"
let email_Validate = "validateemail"
let getBookingURL = "getbookings"
let ListImageUpload_Url = "imageuploadapi.php"
let createListings_URL = "createlisting"
let getSettings_URL = "getsettings"
let setSettings_URL = "setsettings"
let changePassword_URL = "changepassword"
let CurrencyList_URL = "getcurrencylist"
let ChangeCurrency_URL = "changecurrency"
let ListBookingDetails = "getbookingdetails"
let CheckAvailability_URL = "checkavailability"
let ListDetails_URL = "listdetail"
let CreateWishList_URL = "createwishlist"
let AddandRemoveWishList_URL = "addandremovewishlist"
let GetReportList_URL = "getreportlist"
let Read_Review_URL = "readreview"
let Read_Host_Review_URL = "readhostreview"
let get_review = "reviewlist"
let getDashBoard_URL = "dashboard"
let calendar_URL = "getcalendarsetting"
let reservation_URL = "getreservation"
let REPORT_DOCTOR_URL = "reportdoctor"
let Report_User_URL = "reportuser"
let Signup_URL = "usersignup"
let Doctor_SignUp = "doctorsignup"
let Forgot_Password_URL = "forgotpassword"
let type_search_URL = "typesearch"
let change_Reservation_Status_URL = "changereservestatus"
let get_Conversation_URL = "getconversation"
let send_Conversation_URL = "sendconversation"

let API_GET_HOST_COUNTRY = "gethostcountry"
let API_CREATE_HOST_ACCOUNT = "createhostaccount"
let API_CONNECT_HOST_ACCOUNT = "connecthostaccount"
let API_TIME_ZONE = "timezone"
let API_BASE_PRICE = "baseprice"

let API_TRANSACTION_HISTORY = "transactionhistory"
let API_WRITE_REVIEW = "writereview"
let API_EMAIL_VERIFICATION = "emailverification"
let API_ADD_DEVICE_ID = "adddeviceid"
let API_SIGN_OUT = "pushsignout"
let API_DELETE_ACCOUNT = "deleteaccount"


let DOCTOR_PROFILE_API = "doctorprofile"
let DOCTOR_EDIT_PROFILE_URL = "doctoreditprofile"
let DOCTOR_DETAILS_URL = "doctordetails"
let HOSPITAL_DETAILS_URL = "hospitaldetails"
let DOCTOR_SEARCH_URL = "getdoctors"
let FILTER_URL = "filter"
let GET_SLOT_URL = "getslot"
let SET_CALENDAR_SETTING_API = "setcalendarsetting"
let VALIDATE_AMOUNT = "validateamount"
let GET_DOCTOR_ILLNESS_LIST_API = "getdoctorillnesslist"
let BOOKING_APPOINMENT_API = "bookappointment"
let GET_BOOKING_DETAILS = "getbookingdetails"
let CANCEL_BOOKING_API = "cancelbooking"
// CALL URLS
let MAKE_CALL_URL = "makecall"
let CHECK_ROOM_URL = "checkroom"
let MISSED_CALL_URL = "missedcall"
let END_CALL_URL = "endcall"
let PAYMENT_URL = "payment"
let BALLENCE_SHEET_URL = "balancesheet"
let CHECK_CHAT_ROOM_URL = "checkchatroom"
let BLOCK_URL = "block"

// Prescription
let GET_PRESCRIPTION_URL = "getprescription"
let SAVE_PRESCRIPTION_URL = "saveprescription"
let DELETE_PRESCRIPTION_URL = "deleteprescription"

//MANUAL STRIP
let SAVE_STRIPEKEY = "savedstripekey"
let VIEW_STRIPEKEY = "viewdstripekey"
// AddOns
let MOBILE_LOGIN_URL = "mobilelogin"
