// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(Object min, Object max) => "Weight ${min} - ${max} kg";

  static String m1(Object date) => "Booking available until ${date}";

  static String m_pickupSlotsAt(Object name) => "Available times at ${name}";
  static String m_nextAvailableSlot(Object value) => "Next: ${value}";
  static String m_includingFee(Object fee) => "incl. ${fee}";
  static String m_chooseOption(Object option) => "Choose: ${option}";
  static String m_splitOrdersTitle(Object count) => "Your purchase was split into ${count} orders";
  static String m_feastTotalBreakdown(Object base, Object options, Object quantity) => "(Base ${base} + options ${options}) × ${quantity}";
  static String m_chooseRequiredOptions(Object selected, Object total) => "Choose the required options (${selected} of ${total})";
  static String m_feastItemName(Object name) => "${name} feast";
  static String m_feastPriceChangedText(Object total) => "The new total is ${total}. Do you want to continue at the new price?";
  static String m_feastOrderNumber(Object id) => "Order ${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "homeSignOffFirstLine": MessageLookupByLibrary.simpleMessage("Prepared with care"),
    "homeSignOffSecondLine": MessageLookupByLibrary.simpleMessage("every day,"),
    "homeSignOffThirdLine": MessageLookupByLibrary.simpleMessage("the Widam way!"),
    "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
    "mubadaraBookNow": MessageLookupByLibrary.simpleMessage("Book now"),
    "mubadaraSubsidized": MessageLookupByLibrary.simpleMessage("Subsidized"),
    "mubadaraMockBadge": MessageLookupByLibrary.simpleMessage("Eid offer · For citizens"),
    "mubadaraMockSubtitle": MessageLookupByLibrary.simpleMessage("Subsidized price for families in Ramadan"),
    "mubadaraMockBookingDeadline": MessageLookupByLibrary.simpleMessage("9 Dhu al-Hijjah"),
    "mubadaraWeightRange": m0,
    "mubadaraBookingAvailableUntil": m1,
    "homeEarliestDelivery": MessageLookupByLibrary.simpleMessage("Earliest delivery"),
    "homeDeliverTo": MessageLookupByLibrary.simpleMessage("Deliver to"),
    "homeSwitchLanguage": MessageLookupByLibrary.simpleMessage("عربي"),
    "homeTrack": MessageLookupByLibrary.simpleMessage("Track"),
    "homeOrderArrives": MessageLookupByLibrary.simpleMessage("Arrives"),
    "homeOrderStepPlaced": MessageLookupByLibrary.simpleMessage("Ordered"),
    "homeOrderStepPreparing": MessageLookupByLibrary.simpleMessage("Preparing"),
    "homeOrderStepOnTheWay": MessageLookupByLibrary.simpleMessage("On the way"),
    "homeOrderStepDelivered": MessageLookupByLibrary.simpleMessage("Delivered"),
    "homeOrderTitlePlaced": MessageLookupByLibrary.simpleMessage("We received your order"),
    "homeOrderTitlePreparing": MessageLookupByLibrary.simpleMessage("Your order is being prepared"),
    "homeOrderTitleOnTheWay": MessageLookupByLibrary.simpleMessage("Your order is on the way"),
    "homeOrderTitleDelivered": MessageLookupByLibrary.simpleMessage("Your order has been delivered"),
    "accessForbidden": MessageLookupByLibrary.simpleMessage("Access Forbidden"),
    "account": MessageLookupByLibrary.simpleMessage("Account"),
    "accountDeletion": MessageLookupByLibrary.simpleMessage("Account Deletion"),
    "accountDeletionDesc": MessageLookupByLibrary.simpleMessage(
      "We\'re sorry to see you go, but we hope to see you again in the future!",
    ),
    "activateMarketingNotifications": MessageLookupByLibrary.simpleMessage(
      "Activate Marketing and Promotional Notifications",
    ),
    "activeSubscription": MessageLookupByLibrary.simpleMessage(
      "Active\nSubscription",
    ),
    "activeSubscriptions": MessageLookupByLibrary.simpleMessage(
      "Active Subscriptions",
    ),
    "addAPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Add A Payment Method",
    ),
    "addAddress": MessageLookupByLibrary.simpleMessage("Add Address"),
    "addComplaint": MessageLookupByLibrary.simpleMessage("Add Complaint"),
    "addImage": MessageLookupByLibrary.simpleMessage("Add Image"),
    "addMore": MessageLookupByLibrary.simpleMessage("Add More"),
    "addNewAddress": MessageLookupByLibrary.simpleMessage("Add new address"),
    "addNewCard": MessageLookupByLibrary.simpleMessage("Add New Card"),
    "addNewComplaint": MessageLookupByLibrary.simpleMessage(
      "Add new complaint",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("Add to Cart"),
    "addressDetails": MessageLookupByLibrary.simpleMessage(
      "Address Details (Inwani)",
    ),
    "addressHint": MessageLookupByLibrary.simpleMessage(
      "example: behind woqod station",
    ),
    "addressLabel": MessageLookupByLibrary.simpleMessage("Address Label"),
    "addressTitle": MessageLookupByLibrary.simpleMessage("Address Title"),
    "addressTitleHint": MessageLookupByLibrary.simpleMessage(
      "Enter address title",
    ),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allProducts": MessageLookupByLibrary.simpleMessage("All Products"),
    "allRightsReserved": MessageLookupByLibrary.simpleMessage(
      "2026 - Widam - all right reserved",
    ),
    "apartment": MessageLookupByLibrary.simpleMessage("Apartment"),
    "appTitle": MessageLookupByLibrary.simpleMessage("Widam"),
    "apply": MessageLookupByLibrary.simpleMessage("Apply"),
    "applyCoupon": MessageLookupByLibrary.simpleMessage("Apply Coupon"),
    "applyExistingOffer": MessageLookupByLibrary.simpleMessage(
      "Apply existing offer:",
    ),
    "areYouSure": MessageLookupByLibrary.simpleMessage("Are you sure?"),
    "areaName": MessageLookupByLibrary.simpleMessage("Area Name"),
    "areaNameHint": MessageLookupByLibrary.simpleMessage(
      "Select your area name",
    ),
    "asSoonAsPossible": MessageLookupByLibrary.simpleMessage(
      "As soon as possible within 2 hours",
    ),
    "attachedImage": MessageLookupByLibrary.simpleMessage("Attached Image"),
    "attachedImages": MessageLookupByLibrary.simpleMessage("Attached Images"),
    "attachment": MessageLookupByLibrary.simpleMessage("Attachment"),
    "attemptsLeft": MessageLookupByLibrary.simpleMessage("attempts left"),
    "autoOrder": MessageLookupByLibrary.simpleMessage("Auto-Order"),
    "availableSoon": MessageLookupByLibrary.simpleMessage("Available Soon"),
    "avaliablePoints": MessageLookupByLibrary.simpleMessage("Avaliable Points"),
    "badCertificate": MessageLookupByLibrary.simpleMessage("Bad Certificate"),
    "badRequest": MessageLookupByLibrary.simpleMessage("Bad Request"),
    "badResponse": MessageLookupByLibrary.simpleMessage("Bad Response"),
    "bestSeller": MessageLookupByLibrary.simpleMessage("Best Seller"),
    "biMonthly": MessageLookupByLibrary.simpleMessage("Bi Monthly"),
    "biWeekly": MessageLookupByLibrary.simpleMessage("Bi Weekly"),
    "buildingNo": MessageLookupByLibrary.simpleMessage("Building No."),
    "buildingNoHint": MessageLookupByLibrary.simpleMessage(
      "Building or compound number",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("Camera"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cardEndingIn": MessageLookupByLibrary.simpleMessage("Card ending in"),
    "cart": MessageLookupByLibrary.simpleMessage("Cart"),
    "cartEmptyDesc": MessageLookupByLibrary.simpleMessage(
      "Looks like you haven\'t added anything to your cart yet",
    ),
    "cartTotal": MessageLookupByLibrary.simpleMessage("Cart Total"),
    "cartUnathorizedDesc": MessageLookupByLibrary.simpleMessage(
      "To proceed, please sign in or create an account",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "category": MessageLookupByLibrary.simpleMessage("Category"),
    "change": MessageLookupByLibrary.simpleMessage("Change"),
    "changeTimeSlot": MessageLookupByLibrary.simpleMessage("Change\nTime Slot"),
    "changeYourPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Change Your Payment Method",
    ),
    "checkout": MessageLookupByLibrary.simpleMessage("Checkout"),
    "chooseImageSource": MessageLookupByLibrary.simpleMessage(
      "Choose how to add your image",
    ),
    "chooseYourLocation": MessageLookupByLibrary.simpleMessage(
      "Choose your location",
    ),
    "chooseYourSchedule": MessageLookupByLibrary.simpleMessage(
      "Choose your schedule",
    ),
    "chooseYourScheduleDescription": MessageLookupByLibrary.simpleMessage(
      "We deliver your product every day/ week/ month ",
    ),
    "chooseYourTimeSlot": MessageLookupByLibrary.simpleMessage(
      "Choose your Timeslot:",
    ),
    "cityName": MessageLookupByLibrary.simpleMessage("City Name"),
    "cityNameHint": MessageLookupByLibrary.simpleMessage("Select your city"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "commentsAndFeedback": MessageLookupByLibrary.simpleMessage(
      "Comments and Feedback",
    ),
    "complaint": MessageLookupByLibrary.simpleMessage("Complaint"),
    "complaintSubtitle": MessageLookupByLibrary.simpleMessage(
      "We are here to help. Please describe your issue.",
    ),
    "complaintType": MessageLookupByLibrary.simpleMessage("Complaint Type"),
    "complaints": MessageLookupByLibrary.simpleMessage("Complaints"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmLocation": MessageLookupByLibrary.simpleMessage("CONFIRM LOCATION"),
    "confirmation": MessageLookupByLibrary.simpleMessage("Confirmation"),
    "conflictConnection": MessageLookupByLibrary.simpleMessage(
      "Conflict Connection",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage("Connection Error"),
    "contactDriver": MessageLookupByLibrary.simpleMessage("Contact Driver"),
    "contactUs": MessageLookupByLibrary.simpleMessage("Contact Us"),
    "continueShopping": MessageLookupByLibrary.simpleMessage(
      "Continue Shopping",
    ),
    "corporateVideo": MessageLookupByLibrary.simpleMessage("Corporate Video"),
    "country": MessageLookupByLibrary.simpleMessage("Country"),
    "couponDetails": MessageLookupByLibrary.simpleMessage("Coupon Details"),
    "couponItems": MessageLookupByLibrary.simpleMessage("Coupon Items"),
    "couponNo": MessageLookupByLibrary.simpleMessage("Coupon No."),
    "coupons": MessageLookupByLibrary.simpleMessage("Coupons"),
    "credit": MessageLookupByLibrary.simpleMessage("Credit"),
    "customerService": MessageLookupByLibrary.simpleMessage("Customer Service"),
    "customersAlsoBought": MessageLookupByLibrary.simpleMessage(
      "Customers Also Bought",
    ),
    "daily": MessageLookupByLibrary.simpleMessage("Daily"),
    "date": MessageLookupByLibrary.simpleMessage("Date"),
    "dateOfBirth": MessageLookupByLibrary.simpleMessage("Date of Birth"),
    "dateOfBirthHint": MessageLookupByLibrary.simpleMessage(
      "Pick your date of birth",
    ),
    "deadlineExceeded": MessageLookupByLibrary.simpleMessage(
      "Deadline Exceeded",
    ),
    "deals": MessageLookupByLibrary.simpleMessage("Deals"),
    "debit": MessageLookupByLibrary.simpleMessage("Debit"),
    "deleteYourAccount": MessageLookupByLibrary.simpleMessage(
      "Delete your account",
    ),
    "deliveryAddress": MessageLookupByLibrary.simpleMessage("Delivery Address"),
    "deliveryCharges": MessageLookupByLibrary.simpleMessage("Delivery Charges"),
    "deliveryFee": MessageLookupByLibrary.simpleMessage("Delivery Fee"),
    "deliverySlot": MessageLookupByLibrary.simpleMessage("Delivery Slot"),
    "deliverySpeed": MessageLookupByLibrary.simpleMessage("Delivery Speed"),
    "describeYourAddress": MessageLookupByLibrary.simpleMessage(
      "Describe your address",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "discount": MessageLookupByLibrary.simpleMessage("Discount"),
    "dontReceiveTheCode": MessageLookupByLibrary.simpleMessage(
      "Don\'t receive the code?",
    ),
    "driverIsOnTheWay": MessageLookupByLibrary.simpleMessage(
      "Driver is On The Way",
    ),
    "driverIsOutForDelivery": MessageLookupByLibrary.simpleMessage(
      "Driver is out for delivery",
    ),
    "earliestDelivery": MessageLookupByLibrary.simpleMessage(
      "Earliest\nDelivery",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "editProfileDesc": MessageLookupByLibrary.simpleMessage(
      "You can edit your profile here. The mobile number associated with your account cannot be modified:",
    ),
    "editTitle": MessageLookupByLibrary.simpleMessage("Edit The Title"),
    "editYourProfile": MessageLookupByLibrary.simpleMessage(
      "Edit Your Profile",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailHint": MessageLookupByLibrary.simpleMessage(
      "Enter your email (optional)",
    ),
    "endDate": MessageLookupByLibrary.simpleMessage("End Date"),
    "endingOn": MessageLookupByLibrary.simpleMessage("Ending on"),
    "enterAnewTitle": MessageLookupByLibrary.simpleMessage("Enter a new title"),
    "enterCouponCode": MessageLookupByLibrary.simpleMessage(
      "Enter Coupon Code",
    ),
    "enterLocationName": MessageLookupByLibrary.simpleMessage(
      "Enter location name",
    ),
    "enterYourMobileNo": MessageLookupByLibrary.simpleMessage(
      "Enter your mobile no.",
    ),
    "enterYourMobileNumber": MessageLookupByLibrary.simpleMessage(
      "Enter your \nmobile number!",
    ),
    "existingAddresses": MessageLookupByLibrary.simpleMessage(
      "Existing Addresses",
    ),
    "express": MessageLookupByLibrary.simpleMessage("Express"),
    "expressDelivery": MessageLookupByLibrary.simpleMessage("Express Delivery"),
    "expressDescription": MessageLookupByLibrary.simpleMessage(
      "Get express delivery for these items.",
    ),
    "expressPickup": MessageLookupByLibrary.simpleMessage("Express Pickup"),
    "fifthEidDay": MessageLookupByLibrary.simpleMessage("Fifth Day of Eid"),
    "firstEidDay": MessageLookupByLibrary.simpleMessage("First Day of Eid"),
    "firstName": MessageLookupByLibrary.simpleMessage("First Name"),
    "firstNameHint": MessageLookupByLibrary.simpleMessage(
      "Enter your first name",
    ),
    "fourthEidDay": MessageLookupByLibrary.simpleMessage("Fourth Day of Eid"),
    "freiendlyErrorMessage": MessageLookupByLibrary.simpleMessage(
      "Something went wrong! Please contact our customer support.",
    ),
    "frequency": MessageLookupByLibrary.simpleMessage("Frequency"),
    "frequentlyBoughtTogether": MessageLookupByLibrary.simpleMessage(
      "FREQUENTLY BOUGHT TOGETHER",
    ),
    "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
    "fullNameHint": MessageLookupByLibrary.simpleMessage(
      "Enter your full name",
    ),
    "fullyBooked": MessageLookupByLibrary.simpleMessage("Fully Booked"),
    "gallery": MessageLookupByLibrary.simpleMessage("Gallery"),
    "goToLocation": MessageLookupByLibrary.simpleMessage("Go to location"),
    "hello": MessageLookupByLibrary.simpleMessage("Hello"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "internalServerError": MessageLookupByLibrary.simpleMessage(
      "Internal Server Error",
    ),
    "invalidEmail": MessageLookupByLibrary.simpleMessage("Invalid email"),
    "isReadyForSubmission": MessageLookupByLibrary.simpleMessage(
      "is ready for submission!",
    ),
    "itIsEmptyHere": MessageLookupByLibrary.simpleMessage(
      "It is empty here :(",
    ),
    "item": MessageLookupByLibrary.simpleMessage("item"),
    "items": MessageLookupByLibrary.simpleMessage("Items"),
    "itemsInYourOrder": MessageLookupByLibrary.simpleMessage(
      "Items in your order",
    ),
    "keepShopping": MessageLookupByLibrary.simpleMessage("Keep Shopping"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "languageValue": MessageLookupByLibrary.simpleMessage("العربية"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last Name"),
    "lastNameHint": MessageLookupByLibrary.simpleMessage(
      "Enter your last name",
    ),
    "learnAboutWidamPoints": MessageLookupByLibrary.simpleMessage(
      "Learn about Widam points",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Learn More"),
    "locateMe": MessageLookupByLibrary.simpleMessage("Locate Me"),
    "locationEnableMessage": MessageLookupByLibrary.simpleMessage(
      "Enable location service so we know where to drop your order",
    ),
    "locationInformation": MessageLookupByLibrary.simpleMessage(
      "Location Information",
    ),
    "loginDes": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number to register or to\nsign-in to your existing account, we will send verification code!",
    ),
    "loginOrRegister": MessageLookupByLibrary.simpleMessage(
      "Login Or Register",
    ),
    "loyaltyPointsRedeem": MessageLookupByLibrary.simpleMessage(
      "Loyalty Points Redeem",
    ),
    "loyaltyPointsValue": MessageLookupByLibrary.simpleMessage(
      "Loyalty Points Value",
    ),
    "makeThisDefault": MessageLookupByLibrary.simpleMessage(
      "Make This Default",
    ),
    "merge": MessageLookupByLibrary.simpleMessage("Merge"),
    "mergeDescription": MessageLookupByLibrary.simpleMessage(
      "Make deliveries for all items from the main warehouse.",
    ),
    "minimum": MessageLookupByLibrary.simpleMessage("Minimum"),
    "minimumOrderAmount": MessageLookupByLibrary.simpleMessage(
      "Minimum order amount",
    ),
    "missOrMs": MessageLookupByLibrary.simpleMessage("Miss/Ms."),
    "mobileNo": MessageLookupByLibrary.simpleMessage("Mobile No."),
    "monthly": MessageLookupByLibrary.simpleMessage("Monthly"),
    "moreDetails": MessageLookupByLibrary.simpleMessage("More Details"),
    "mr": MessageLookupByLibrary.simpleMessage("Mr."),
    "mrs": MessageLookupByLibrary.simpleMessage("Mrs."),
    "mustBeEightDigits": MessageLookupByLibrary.simpleMessage(
      "Must be 8 digits",
    ),
    "mustBeElevenDigits": MessageLookupByLibrary.simpleMessage(
      "Must be 11 digits",
    ),
    "myAccount": MessageLookupByLibrary.simpleMessage("My Account"),
    "myAddressees": MessageLookupByLibrary.simpleMessage("My Addresses"),
    "myOrders": MessageLookupByLibrary.simpleMessage("My Orders"),
    "nameAtoZ": MessageLookupByLibrary.simpleMessage("Name A to Z"),
    "nameZtoA": MessageLookupByLibrary.simpleMessage("Name Z to A"),
    "nearestTimeSlot": MessageLookupByLibrary.simpleMessage("NEAREST TIMESLOT"),
    "nearestTimeSlotDescription": MessageLookupByLibrary.simpleMessage(
      "We\'ve automatically set the earliest delivery time slot for you. If you prefer a different delivery time, No worries! You can easily change it on the checkout page!",
    ),
    "newAccount": MessageLookupByLibrary.simpleMessage("New account!"),
    "newAccountDesc": MessageLookupByLibrary.simpleMessage(
      "No account linked to your phone number. We\'ll create a new one using this number",
    ),
    "newVersion": MessageLookupByLibrary.simpleMessage("New Version"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noActiveSubscriptions": MessageLookupByLibrary.simpleMessage(
      "No Active subscriptions",
    ),
    "noCouponsYet": MessageLookupByLibrary.simpleMessage("No Coupons Yet"),
    "noDatesAvailable": MessageLookupByLibrary.simpleMessage(
      "No dates available",
    ),
    "noInternetConnection": MessageLookupByLibrary.simpleMessage(
      "No Internet Connection",
    ),
    "noLoyaltyProgramDesc": MessageLookupByLibrary.simpleMessage(
      "No loyalty program are available now. Please check back later or contact our customer support to activate your membership.",
    ),
    "noPastOrders": MessageLookupByLibrary.simpleMessage("No Past Orders"),
    "noProductsMatchingYourSelection": MessageLookupByLibrary.simpleMessage(
      "No products matching your selection",
    ),
    "noTransactionHistory": MessageLookupByLibrary.simpleMessage(
      "No Transaction History",
    ),
    "no_content_available": MessageLookupByLibrary.simpleMessage(
      "No content available",
    ),
    "no_more_data": MessageLookupByLibrary.simpleMessage("No more data"),
    "notFound": MessageLookupByLibrary.simpleMessage("Not Found"),
    "notNow": MessageLookupByLibrary.simpleMessage("NOT NOW"),
    "notification": MessageLookupByLibrary.simpleMessage("Notification"),
    "notificationsSettings": MessageLookupByLibrary.simpleMessage(
      "Notifications Settings",
    ),
    "office": MessageLookupByLibrary.simpleMessage("Office"),
    "ok": MessageLookupByLibrary.simpleMessage("Ok"),
    "on": MessageLookupByLibrary.simpleMessage("On"),
    "onlineChat": MessageLookupByLibrary.simpleMessage("Online Chat"),
    "openOrders": MessageLookupByLibrary.simpleMessage("Open Orders"),
    "openingHoures": MessageLookupByLibrary.simpleMessage("Opening Hours"),
    "optional": MessageLookupByLibrary.simpleMessage("Optional"),
    "order": MessageLookupByLibrary.simpleMessage("Order"),
    "orderAgain": MessageLookupByLibrary.simpleMessage("Order Again"),
    "orderAmount": MessageLookupByLibrary.simpleMessage("Order Amount"),
    "orderIsDelivered": MessageLookupByLibrary.simpleMessage(
      "Order is Delivered",
    ),
    "orderNumber": MessageLookupByLibrary.simpleMessage("Order Number"),
    "orderReview": MessageLookupByLibrary.simpleMessage("Order Review"),
    "orderSummary": MessageLookupByLibrary.simpleMessage("Order Summary"),
    "orderTotal": MessageLookupByLibrary.simpleMessage("Order Total"),
    "orderedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Ordered Successfully",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("Orders"),
    "ordersUpdates": MessageLookupByLibrary.simpleMessage("Orders Updates"),
    "otpHeaderDes": MessageLookupByLibrary.simpleMessage(
      "We\'ve sent you a code. Please enter the received code to proceed.",
    ),
    "otpHeaderTitle": MessageLookupByLibrary.simpleMessage(
      "Hello Again!\nLet\'s verify your number.",
    ),
    "otpMinLength": MessageLookupByLibrary.simpleMessage("Should be 6 digits"),
    "ourService": MessageLookupByLibrary.simpleMessage("Our service"),
    "outOfStock": MessageLookupByLibrary.simpleMessage("Out of Stock"),
    "packageIsLoaded": MessageLookupByLibrary.simpleMessage(
      "Package is Loaded",
    ),
    "pastOrders": MessageLookupByLibrary.simpleMessage("Past\nOrders"),
    "pastOrdersTitle": MessageLookupByLibrary.simpleMessage("Past Orders"),
    "paymentFailed": MessageLookupByLibrary.simpleMessage("Payment Failed"),
    "paymentMethod": MessageLookupByLibrary.simpleMessage("Payment Method"),
    "paymentMethodDescription": MessageLookupByLibrary.simpleMessage(
      "By clicking on Change, you can change your payment method. Once you\'ve found a suitable option, you can select it!",
    ),
    "pendingOrderDescription": MessageLookupByLibrary.simpleMessage(
      "Click to Track",
    ),
    "pendingOrderTitle": MessageLookupByLibrary.simpleMessage(
      "My Ongoing Orders",
    ),
    "pickImage": MessageLookupByLibrary.simpleMessage("Pick Image"),
    "pickYouTimeSlot": MessageLookupByLibrary.simpleMessage(
      "Pick your time slot",
    ),
    "pickup": MessageLookupByLibrary.simpleMessage("Pickup"),
    "pickupDate": MessageLookupByLibrary.simpleMessage("Pickup Date"),
    "pickupDescription": MessageLookupByLibrary.simpleMessage(
      "Pick up your items from the nearest warehouse.",
    ),
    "pickupDetails": MessageLookupByLibrary.simpleMessage("Pickup Details"),
    "pickupLocation": MessageLookupByLibrary.simpleMessage("Pick-Up Location"),
    "pickupPointsValidationMsg": MessageLookupByLibrary.simpleMessage(
      "Please select a pickup point",
    ),
    "pickupTime": MessageLookupByLibrary.simpleMessage("Pickup Time"),
    "pickupTimeSlot": MessageLookupByLibrary.simpleMessage(
      "Nearest\nPickup\nTime",
    ),
    "placeOrder": MessageLookupByLibrary.simpleMessage("Place Order"),
    "pleaseSelectImageSource": MessageLookupByLibrary.simpleMessage(
      "Please select image source",
    ),
    "points": MessageLookupByLibrary.simpleMessage("Points"),
    "pointsExpiringWithIn": MessageLookupByLibrary.simpleMessage(
      "points expiring with in",
    ),
    "pointsHistory": MessageLookupByLibrary.simpleMessage("Points History"),
    "priceHighToLow": MessageLookupByLibrary.simpleMessage("Price High to Low"),
    "priceLowToHigh": MessageLookupByLibrary.simpleMessage("Price Low to High"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "proceed": MessageLookupByLibrary.simpleMessage("Proceed"),
    "proceedToCheckout": MessageLookupByLibrary.simpleMessage(
      "Proceed To Checkout",
    ),
    "proceedToCheckoutDescription": MessageLookupByLibrary.simpleMessage(
      "By clicking on Proceed, you will be directed to checkout page, where you can select your delivery address, payment options, delivery time.",
    ),
    "productLabels": MessageLookupByLibrary.simpleMessage("Product Labels"),
    "productQuality": MessageLookupByLibrary.simpleMessage("Product Quality"),
    "profileGreetings": MessageLookupByLibrary.simpleMessage(
      "Hello! Nice to meet you",
    ),
    "profileGreetingsDescription": MessageLookupByLibrary.simpleMessage(
      "Welcome to the destination for all your fresh needs, tailored for families in Qatar.",
    ),
    "purchase": MessageLookupByLibrary.simpleMessage("Purchase"),
    "qar": MessageLookupByLibrary.simpleMessage("QAR"),
    "qatar": MessageLookupByLibrary.simpleMessage("Qatar"),
    "qatariPhoneNumberValidator": MessageLookupByLibrary.simpleMessage(
      "Qatari phone number must start with 3, 5, 6, or 7",
    ),
    "qidAttached": MessageLookupByLibrary.simpleMessage("QID attached"),
    "qidInvalidMessage": MessageLookupByLibrary.simpleMessage(
      "Sorry, this ID is incorrect :(",
    ),
    "qidValidMessage": MessageLookupByLibrary.simpleMessage(
      "This ID has been validated successfully!",
    ),
    "quantity": MessageLookupByLibrary.simpleMessage("Quantity"),
    "reachOutToUs": MessageLookupByLibrary.simpleMessage("Reach out to us"),
    "recentlyViewed": MessageLookupByLibrary.simpleMessage("Recently Viewed"),
    "reciverInformation": MessageLookupByLibrary.simpleMessage(
      "Reciver Information",
    ),
    "recommendations": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "redeem": MessageLookupByLibrary.simpleMessage("Redeem"),
    "redeemPointsConfirmation": MessageLookupByLibrary.simpleMessage(
      "You will redeem your points.",
    ),
    "redeemYourPoints": MessageLookupByLibrary.simpleMessage(
      "Redeem Your Points",
    ),
    "refineYourSearch": MessageLookupByLibrary.simpleMessage(
      "Refine your search",
    ),
    "reorder": MessageLookupByLibrary.simpleMessage("Reorder"),
    "replace": MessageLookupByLibrary.simpleMessage("Replace"),
    "requestError": MessageLookupByLibrary.simpleMessage("Request Error"),
    "required": MessageLookupByLibrary.simpleMessage("Required"),
    "resendMyCode": MessageLookupByLibrary.simpleMessage("Resend my code"),
    "returnToShop": MessageLookupByLibrary.simpleMessage("Return To Shop"),
    "reviewAndConfirm": MessageLookupByLibrary.simpleMessage(
      "Review \n& confirm",
    ),
    "reviewQuestion": MessageLookupByLibrary.simpleMessage(
      "How was your order from\nWidam?",
    ),
    "reviewYourOrder": MessageLookupByLibrary.simpleMessage(
      "Review Your Order",
    ),
    "salesInvoice": MessageLookupByLibrary.simpleMessage("Sales Invoice"),
    "salesOrderDetails": MessageLookupByLibrary.simpleMessage(
      "Sales Order Details",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveCardForFutureOrders": MessageLookupByLibrary.simpleMessage(
      "Save card for future orders",
    ),
    "scanCodeMsg": MessageLookupByLibrary.simpleMessage(
      "Scan this QR code to get your Adhia",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "searchAllProducts": MessageLookupByLibrary.simpleMessage(
      "Search all products",
    ),
    "searchDescription": MessageLookupByLibrary.simpleMessage(
      "Search for any products in our catalog. Use Categories on the left vertical bar to filter your search.",
    ),
    "searchForAnyProduct": MessageLookupByLibrary.simpleMessage(
      "Search for any product",
    ),
    "secondEidDay": MessageLookupByLibrary.simpleMessage("Second Day of Eid"),
    "select": MessageLookupByLibrary.simpleMessage("Select"),
    "selectComplaintType": MessageLookupByLibrary.simpleMessage(
      "Select Complaint Type",
    ),
    "selectItemGroupDescription": MessageLookupByLibrary.simpleMessage(
      "Select Category to filter your search per category. Change between categories to find the its subcategories and items.",
    ),
    "selectOptions": MessageLookupByLibrary.simpleMessage("Select Options"),
    "selectYourAddress": MessageLookupByLibrary.simpleMessage(
      "Select Your Address",
    ),
    "selectYourDeliverySlot": MessageLookupByLibrary.simpleMessage(
      "Select your delivery slot",
    ),
    "selectYourPickupSlot": MessageLookupByLibrary.simpleMessage(
      "Select your pickup slot",
    ),
    "selectYourProducts": MessageLookupByLibrary.simpleMessage(
      "Select Your\nProducts",
    ),
    "serviceFee": MessageLookupByLibrary.simpleMessage("Service Fee"),
    "setUpYourPlan": MessageLookupByLibrary.simpleMessage("Set up your plan"),
    "setYourSchedule": MessageLookupByLibrary.simpleMessage(
      "Set Your\nSchedule",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "seventhEidDay": MessageLookupByLibrary.simpleMessage("Seventh Day of Eid"),
    "shipTo": MessageLookupByLibrary.simpleMessage("Ship To"),
    "shouldBeNumber": MessageLookupByLibrary.simpleMessage("Should be number"),
    "signOut": MessageLookupByLibrary.simpleMessage("Sign Out"),
    "sixthEidDay": MessageLookupByLibrary.simpleMessage("Sixth Day of Eid"),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "slotterFeesValidationMsg": MessageLookupByLibrary.simpleMessage(
      "Please select slotter fees",
    ),
    "sortBy": MessageLookupByLibrary.simpleMessage("Sort By"),
    "specifications": MessageLookupByLibrary.simpleMessage("Specifications"),
    "split": MessageLookupByLibrary.simpleMessage("Split"),
    "splitDescription": MessageLookupByLibrary.simpleMessage(
      "Split cart for 2-hour delivery from your nearest warehouse.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Start Date"),
    "streetNo": MessageLookupByLibrary.simpleMessage("Street No."),
    "streetNoHint": MessageLookupByLibrary.simpleMessage(
      "Enter your street number",
    ),
    "subTotal": MessageLookupByLibrary.simpleMessage("Sub Total"),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "subscribe": MessageLookupByLibrary.simpleMessage("Subscribe"),
    "subscriptionDescription": MessageLookupByLibrary.simpleMessage(
      "We\'ll send you a notification prior to your\nnext scheduled delivery.",
    ),
    "subscriptionDetails": MessageLookupByLibrary.simpleMessage(
      "Subscription Details",
    ),
    "subscriptionEndsOn": MessageLookupByLibrary.simpleMessage(
      "Subscription ends on",
    ),
    "subscriptionStartsOn": MessageLookupByLibrary.simpleMessage(
      "Subscription starts on",
    ),
    "technicalIssue": MessageLookupByLibrary.simpleMessage("Technical Issue"),
    "termAndConditionsPrefix": MessageLookupByLibrary.simpleMessage(
      "I have read and agree to the",
    ),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "test": MessageLookupByLibrary.simpleMessage("Test"),
    "theOrderIsNearlyWithYou": MessageLookupByLibrary.simpleMessage(
      "The order is nearly with you",
    ),
    "theseItemsAreNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Some items in your cart are now unavailable due to your location change. Please review your cart",
    ),
    "thirdEidDay": MessageLookupByLibrary.simpleMessage("Third Day of Eid"),
    "timeSlot": MessageLookupByLibrary.simpleMessage("Time slot"),
    "timeSlotChangerDescription": MessageLookupByLibrary.simpleMessage(
      "Click here to select a different delivery time. A selection of available timeslots will be presented for you to choose from. Once you\'ve found a suitable option, click \'Select\' to update your delivery timeslot.",
    ),
    "timeToUpdate": MessageLookupByLibrary.simpleMessage("Time To Update!"),
    "title": MessageLookupByLibrary.simpleMessage("Title"),
    "toUnlock": MessageLookupByLibrary.simpleMessage("to unlock"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalEarned": MessageLookupByLibrary.simpleMessage("Total Earned"),
    "totalRedeemed": MessageLookupByLibrary.simpleMessage("Total Redeemed"),
    "totalSaving": MessageLookupByLibrary.simpleMessage("Total Saving"),
    "trackOrder": MessageLookupByLibrary.simpleMessage("Track Order"),
    "transactionHistory": MessageLookupByLibrary.simpleMessage(
      "Transaction History",
    ),
    "unauthorized": MessageLookupByLibrary.simpleMessage("Unauthorized"),
    "unprocessableEntity": MessageLookupByLibrary.simpleMessage(
      "Unprocessable Entity",
    ),
    "unsubscribe": MessageLookupByLibrary.simpleMessage("Unsubscribe"),
    "update": MessageLookupByLibrary.simpleMessage("Update"),
    "updateAddress": MessageLookupByLibrary.simpleMessage("Update Address"),
    "validateButtonMessage": MessageLookupByLibrary.simpleMessage(
      "Please validate your ID",
    ),
    "verificationCode": MessageLookupByLibrary.simpleMessage(
      "Verification code",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Verify"),
    "version": MessageLookupByLibrary.simpleMessage("Version"),
    "view": MessageLookupByLibrary.simpleMessage("View"),
    "viewAllCategories": MessageLookupByLibrary.simpleMessage(
      "View All Categories",
    ),
    "viewCart": MessageLookupByLibrary.simpleMessage("View Cart"),
    "villa": MessageLookupByLibrary.simpleMessage("Villa"),
    "weekly": MessageLookupByLibrary.simpleMessage("Weekly"),
    "widam": MessageLookupByLibrary.simpleMessage("Widam"),
    "widamLoyaltyProgram": MessageLookupByLibrary.simpleMessage(
      "Widam Loyalty Program",
    ),
    "widamPoints": MessageLookupByLibrary.simpleMessage("Widam Points"),
    "widamWallet": MessageLookupByLibrary.simpleMessage("Widam Wallet"),
    "widamWalletDescription": MessageLookupByLibrary.simpleMessage(
      "Simplify your checkout experience with Widam wallet!",
    ),
    "writeDiscription": MessageLookupByLibrary.simpleMessage(
      "Write Discription",
    ),
    "writeYourCommentHere": MessageLookupByLibrary.simpleMessage(
      "Write your comment here...",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "youHave": MessageLookupByLibrary.simpleMessage("You have"),
    "youHaveItemsAddedToYourCart": MessageLookupByLibrary.simpleMessage(
      "You have items added to your cart",
    ),
    "yourAddresses": MessageLookupByLibrary.simpleMessage("Your Addresses"),
    "yourCartDetails": MessageLookupByLibrary.simpleMessage(
      "Your Cart Details",
    ),
    "yourCartIsEmpty": MessageLookupByLibrary.simpleMessage(
      "Your cart is empty",
    ),
    "yourComment": MessageLookupByLibrary.simpleMessage("Your Comment"),
    "yourCoupons": MessageLookupByLibrary.simpleMessage("Your\nCoupons"),
    "yourDetails": MessageLookupByLibrary.simpleMessage("Your Details"),
    "yourSubscription": MessageLookupByLibrary.simpleMessage(
      "Your subscription",
    ),
    "zoneNumber": MessageLookupByLibrary.simpleMessage("Zone Number"),
    "zoneNumberHint": MessageLookupByLibrary.simpleMessage("Select your zone"),
    "mubadaraOrderBannerTitle": MessageLookupByLibrary.simpleMessage("Mubadara order"),
    "mubadaraOrderBannerText": MessageLookupByLibrary.simpleMessage("Choose delivery or pickup from a butchery or pickup point. Options for Mubadara products only."),
    "mubadaraTag": MessageLookupByLibrary.simpleMessage("Mubadara"),
    "fulfilmentMethod": MessageLookupByLibrary.simpleMessage("Receiving method"),
    "fulfilmentDelivery": MessageLookupByLibrary.simpleMessage("Delivery"),
    "fulfilmentDeliverySubtitle": MessageLookupByLibrary.simpleMessage("To your address"),
    "fulfilmentPickup": MessageLookupByLibrary.simpleMessage("Pickup"),
    "fulfilmentPickupSubtitle": MessageLookupByLibrary.simpleMessage("From a butchery or pickup point"),
    "deliverTo": MessageLookupByLibrary.simpleMessage("Deliver to"),
    "addDeliveryAddress": MessageLookupByLibrary.simpleMessage("Add a delivery address"),
    "deliveryTime": MessageLookupByLibrary.simpleMessage("Delivery time"),
    "pickupPlace": MessageLookupByLibrary.simpleMessage("Pickup place"),
    "pickupTimeTitle": MessageLookupByLibrary.simpleMessage("Pickup time"),
    "pickupSlotsAt": m_pickupSlotsAt,
    "choosePickupPlaceFirst": MessageLookupByLibrary.simpleMessage("Choose a pickup place first to see its times"),
    "slotFull": MessageLookupByLibrary.simpleMessage("Full"),
    "noPickupSlots": MessageLookupByLibrary.simpleMessage("No pickup times are available at this place."),
    "noDeliverySlots": MessageLookupByLibrary.simpleMessage("No delivery times are available."),
    "unavailablePickupPoints": MessageLookupByLibrary.simpleMessage("Not available for your cart"),
    "reasonNotOfferedForItem": MessageLookupByLibrary.simpleMessage("Doesn't offer every item in your cart"),
    "reasonNoSlotsConfigured": MessageLookupByLibrary.simpleMessage("No pickup times yet"),
    "reasonInsufficientStock": MessageLookupByLibrary.simpleMessage("Not enough stock for your cart"),
    "reasonNoCapacity": MessageLookupByLibrary.simpleMessage("All times are fully booked"),
    "noEligiblePickupPoints": MessageLookupByLibrary.simpleMessage("No pickup place can take your order right now."),
    "switchToDelivery": MessageLookupByLibrary.simpleMessage("Switch to delivery"),
    "nextAvailableSlot": m_nextAvailableSlot,
    "openMap": MessageLookupByLibrary.simpleMessage("Map"),
    "whoCollects": MessageLookupByLibrary.simpleMessage("Who will collect the order?"),
    "collectorMe": MessageLookupByLibrary.simpleMessage("Me"),
    "collectorSomeoneElse": MessageLookupByLibrary.simpleMessage("Someone else"),
    "collectorName": MessageLookupByLibrary.simpleMessage("Collector's name"),
    "collectorQid": MessageLookupByLibrary.simpleMessage("Collector's ID number (QID)"),
    "qidHint": MessageLookupByLibrary.simpleMessage("11 digits"),
    "collectorIdReminder": MessageLookupByLibrary.simpleMessage("The collector must show their original ID at pickup."),
    "saveCollector": MessageLookupByLibrary.simpleMessage("Save collector"),
    "missingDeliverySlot": MessageLookupByLibrary.simpleMessage("Choose a delivery time to continue"),
    "missingDeliveryAddress": MessageLookupByLibrary.simpleMessage("Add a delivery address to continue"),
    "missingPickupPoint": MessageLookupByLibrary.simpleMessage("Choose a pickup place to continue"),
    "missingPickupSlot": MessageLookupByLibrary.simpleMessage("Choose a pickup time to continue"),
    "missingCollector": MessageLookupByLibrary.simpleMessage("Choose who will collect the order"),
    "missingCollectorDetails": MessageLookupByLibrary.simpleMessage("Enter the collector's name and ID number"),
    "missingLineQid": MessageLookupByLibrary.simpleMessage("Add an ID number for every item"),
    "missingPaymentMethod": MessageLookupByLibrary.simpleMessage("Choose a payment method to continue"),
    "lineQidTitle": MessageLookupByLibrary.simpleMessage("ID numbers for your items"),
    "lineQidMissing": MessageLookupByLibrary.simpleMessage("ID number needed"),
    "addQid": MessageLookupByLibrary.simpleMessage("Add ID number"),
    "qidNumber": MessageLookupByLibrary.simpleMessage("ID number (QID)"),
    "qidPhoto": MessageLookupByLibrary.simpleMessage("ID photo"),
    "pickupFee": MessageLookupByLibrary.simpleMessage("Pickup fee"),
    "freeFee": MessageLookupByLibrary.simpleMessage("Free"),
    "pickupPaidOnline": MessageLookupByLibrary.simpleMessage("Pickup orders are paid online."),
    "noticePickupPointCleared": MessageLookupByLibrary.simpleMessage("Your pickup place can no longer take your order. Choose another one."),
    "noticeTimeSlotChanged": MessageLookupByLibrary.simpleMessage("Your pickup time changed to the next available one. Check it before you confirm."),
    "errPickupNotOffered": MessageLookupByLibrary.simpleMessage("Pickup isn't offered for this order."),
    "errDeliveryNotOffered": MessageLookupByLibrary.simpleMessage("Delivery isn't offered for this order."),
    "errPickupNotConfigured": MessageLookupByLibrary.simpleMessage("Pickup isn't ready yet. Please try again later."),
    "errPickupPointNotEligible": MessageLookupByLibrary.simpleMessage("This pickup place can't take your order. Choose another one."),
    "errPickupPointRequired": MessageLookupByLibrary.simpleMessage("Choose a pickup place first."),
    "errTimeSlotRequired": MessageLookupByLibrary.simpleMessage("Choose a pickup time."),
    "errTimeSlotNotAvailable": MessageLookupByLibrary.simpleMessage("This time is no longer available. Choose another one."),
    "errCollectorTypeRequired": MessageLookupByLibrary.simpleMessage("Choose who will collect the order."),
    "errCollectorDetailsRequired": MessageLookupByLibrary.simpleMessage("Enter the collector's name and ID number."),
    "errInvalidCollectorQid": MessageLookupByLibrary.simpleMessage("The collector's ID number must be a valid 11-digit number."),
    "errOnlinePaymentRequired": MessageLookupByLibrary.simpleMessage("Pickup orders are paid online. Choose an online payment method."),
    "errPickupNotReady": MessageLookupByLibrary.simpleMessage("Complete your pickup details before you confirm."),
    "errInsufficientStock": MessageLookupByLibrary.simpleMessage("The stock at your pickup place is no longer enough. Choose another place."),
    "errOrderRejectedAfterPayment": MessageLookupByLibrary.simpleMessage("Your payment was received, but your pickup time or the stock at your pickup place is no longer available. Our team will refund you and contact you."),
    "pickupDetailsTitle": MessageLookupByLibrary.simpleMessage("Pickup details"),
    "pickupSlotLabel": MessageLookupByLibrary.simpleMessage("Time"),
    "collectorLabel": MessageLookupByLibrary.simpleMessage("Collector"),
    "idNumberLabel": MessageLookupByLibrary.simpleMessage("ID number"),
    "pickupConfirmNote": MessageLookupByLibrary.simpleMessage("The collector must show the original ID that matches the saved number, with the order number, at the pickup place."),
    "viewPickupQr": MessageLookupByLibrary.simpleMessage("Show pickup QR code"),
    "couponStatusActive": MessageLookupByLibrary.simpleMessage("Active"),
    "couponStatusDelivered": MessageLookupByLibrary.simpleMessage("Collected"),
    "couponStatusInactive": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "couponStatusNoShow": MessageLookupByLibrary.simpleMessage("Not collected"),
    "pickupQrMsg": MessageLookupByLibrary.simpleMessage("Show this code at the pickup place"),
    "qrUnavailable": MessageLookupByLibrary.simpleMessage("The QR code shows only while the coupon is active."),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "slaughterFee": MessageLookupByLibrary.simpleMessage("Slaughter fee"),
    "slaughterFeeHint": MessageLookupByLibrary.simpleMessage("Added per head and included in the total below"),
    "includingFee": m_includingFee,
    "chooseOption": m_chooseOption,
    "readMore": MessageLookupByLibrary.simpleMessage("Read more"),
    "readLess": MessageLookupByLibrary.simpleMessage("Show less"),
    "qidDetailsTitle": MessageLookupByLibrary.simpleMessage("ID card details"),
    "qidDetailsSubtitle": MessageLookupByLibrary.simpleMessage("Needed to check that you are eligible for the initiative"),
    "qidPhotoHint": MessageLookupByLibrary.simpleMessage("Take or upload a photo"),
    "qidPhotoAdded": MessageLookupByLibrary.simpleMessage("Added · Change"),
    "qidPrivacyNote": MessageLookupByLibrary.simpleMessage("A clear photo of the whole card. The details are only used to check eligibility."),
    "qidLengthError": MessageLookupByLibrary.simpleMessage("The ID number must be 11 digits"),
    "missingQidNumber": MessageLookupByLibrary.simpleMessage("Enter the ID number"),
    "missingQidPhoto": MessageLookupByLibrary.simpleMessage("Add a photo of the ID"),
    "increaseQuantity": MessageLookupByLibrary.simpleMessage("Increase quantity"),
    "decreaseQuantity": MessageLookupByLibrary.simpleMessage("Decrease quantity"),
    "continueToCheckout": MessageLookupByLibrary.simpleMessage("Continue to checkout"),
    "productsTotal": MessageLookupByLibrary.simpleMessage("Products total"),
    "slaughterAndCuttingFees": MessageLookupByLibrary.simpleMessage("Slaughter and cutting fees"),
    "deliveryOrPickup": MessageLookupByLibrary.simpleMessage("Delivery / pickup"),
    "decidedAtCheckout": MessageLookupByLibrary.simpleMessage("Set at checkout"),
    "removeFromCart": MessageLookupByLibrary.simpleMessage("Remove from cart"),
    "orderConfirmed": MessageLookupByLibrary.simpleMessage("Your order is confirmed"),
    "deliveryDetailsTitle": MessageLookupByLibrary.simpleMessage("Delivery details"),
    "deliveryAddressLabel": MessageLookupByLibrary.simpleMessage("Address"),
    "orderConfirmedDeliveryNote": MessageLookupByLibrary.simpleMessage("You will get a message when your order is out for delivery. You can follow it from “Track Order”."),
    "backToHome": MessageLookupByLibrary.simpleMessage("Back to home"),
    "splitOrdersTitle": m_splitOrdersTitle,
    "splitOrdersText": MessageLookupByLibrary.simpleMessage("Each order is delivered separately."),
    "feastTag": MessageLookupByLibrary.simpleMessage("Feast"),
    "feastsTitle": MessageLookupByLibrary.simpleMessage("Feasts"),
    "feastsSubtitle": MessageLookupByLibrary.simpleMessage("Choose the lamb, then the kitchen"),
    "priceFrom": MessageLookupByLibrary.simpleMessage("From"),
    "chooseKitchen": MessageLookupByLibrary.simpleMessage("Choose the kitchen"),
    "chooseKitchenHint": MessageLookupByLibrary.simpleMessage("Choose a kitchen to see its options and prices"),
    "noFeastKitchens": MessageLookupByLibrary.simpleMessage("No kitchen is available for this lamb right now"),
    "feastBasePrice": MessageLookupByLibrary.simpleMessage("Base price"),
    "feastOptionsHint": MessageLookupByLibrary.simpleMessage("Choose every required option. Any option with a price is added to the base price."),
    "feastTotalBreakdown": m_feastTotalBreakdown,
    "chooseRequiredOptions": m_chooseRequiredOptions,
    "wholeLambOneTray": MessageLookupByLibrary.simpleMessage("“No cutting” cooks the whole lamb on one tray"),
    "feastItemName": m_feastItemName,
    "feastKitchen": MessageLookupByLibrary.simpleMessage("Kitchen"),
    "editFeastOptions": MessageLookupByLibrary.simpleMessage("Edit options"),
    "saveFeastOptions": MessageLookupByLibrary.simpleMessage("Save changes"),
    "feastOptionsTotal": MessageLookupByLibrary.simpleMessage("Feast options"),
    "feastInCartTitle": MessageLookupByLibrary.simpleMessage("Your cart has a feast"),
    "feastInCartText": MessageLookupByLibrary.simpleMessage("A feast is ordered on its own. Complete the feast order first, or empty the cart to add this product."),
    "otherItemsInCartTitle": MessageLookupByLibrary.simpleMessage("Your cart has other products"),
    "otherItemsInCartText": MessageLookupByLibrary.simpleMessage("A feast is ordered on its own. Complete your current order first, or empty the cart to add the feast."),
    "goToTheCart": MessageLookupByLibrary.simpleMessage("Go to the cart"),
    "clearCartAndAdd": MessageLookupByLibrary.simpleMessage("Empty the cart and add the product"),
    "feastUnavailable": MessageLookupByLibrary.simpleMessage("These feast options are no longer available. Edit them or remove the feast."),
    "feastOnlinePaymentOnly": MessageLookupByLibrary.simpleMessage("A feast is paid online only. Change the payment method."),
    "feastPriceChangedTitle": MessageLookupByLibrary.simpleMessage("The feast price has changed"),
    "feastPriceChangedText": m_feastPriceChangedText,
    "continueAtNewPrice": MessageLookupByLibrary.simpleMessage("Continue"),
    "feastReorderHint": MessageLookupByLibrary.simpleMessage("Same kitchen and options, at today's prices"),
    "feastOrderNumber": m_feastOrderNumber,
  };
}
