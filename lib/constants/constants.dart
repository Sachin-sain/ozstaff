class GetXStorageConstants {
  static const authToken = "Authorization";
  static const onBoarding = "onBoarding";
  static const userId = "userId";
  static const userName = "userName";
  static const email = "email";
  static const isUserLogged = "isUserLogged";
  static const profilePic = "profilePic";
  static const availability = "employee_type";
  static const reasonList = "reasonList";
  static const isRemember = "isRemember";
  static const userEmail = "userEmail";
  static const userPassword = "userPassword";
  static const status = "userPassword";
  static const firebaseID = "firebaseId";
  static const latitude = "latitude";
  static const longitude = "longitude";
  static const fcmToken = "fcmToken";
}

class Constants {
  static const responseError = 'ERROR';
  static const kSupportNumber = '0397931133';
  static const responseSuccess = 'SUCCESS';
  static const someThingWentWrong = 'Something went wrong.';
  static const reCaptchaSiteKey = '6LdpybgmAAAAAISLIzZ5Orj6922divJgT3_EeYJh';
  static const logoutMessage =
      'You have logged in on another device. Please login again to continue on this device.';
  static const nonApplied = 'notapplied';
  static const emptyAppliedErrorMessage = 'You don\'t have any applied jobs';
  static const noTicketsFoundErrorMessage = 'No ticket found. Please retry';
  static const noTicketsAvailableErrorMessage =
      'You Don\'t have any  tickets, click button to raise payroll ticket.';
  static const noNotificationMessage = 'You don\'t  have any notification.';
  static const noChatMessage = 'There are no message in this chat yet';

  static const emptyOpenJobsErrorMessage = 'You don\'t  have jobs to apply';
  static const emptyCurrentWeekErrorMessage =
      'You don\'t have any shift this week';

  static const shareMessage =
      'Local experts in Recruitment & Workplace services. Guaranteed compliance with Australian ethical employment, safety and industry standards. https://apps.apple.com/in/app/ozstaff-app/id1596093876';
  static const privacyPolicy =
      'https://ozstaff.com/privacy-policy?device=mobile';
  static const termsCondition =
      'https://ozstaff.com/terms-conditions?device=mobil';

  static const kFirebasePassword = '123456';
}

class ControllerBuilders {
  static String loginController = 'LoginController';
  static String jobController = 'JobController';
  static String shiftController = 'ShiftController';
  static String faceController = 'FaceController';
  static String forgotPassword = 'ForgotPassword';
  static String otp = 'Otp';
  static String createPassword = 'CreatePassword';
  static String reportController = 'reportController';
  static String logoutController = 'logoutController';
  static String homeController = 'homeController';
  static String jobDetailsController = 'JobDetailsController';
  static String ticketController = 'TicketController';
  static String notificationController = 'NotificationController';
  static String createTicketController = 'CreateTicketController';
  static String shiftDetailsController = 'ShiftDetailsController';
  static String chatController = 'ChatController';
  static String switchController = 'switchController';
  static String profileAvailability = 'ProfileAvailabilityController';
  static String attendenceController = 'AttendenceController';
}

class DateFormats {
  static String yyyyMMddWithDash = 'YYYY-MM-dd';
  static String ddMMMWithSpace = 'dd MMM';
  static String eeeDdMMMyyyy = 'EEEE dd MMM yyyy';
  static String ddMMMyyyy = 'dd MMM yyyy';
  static String eDDMMM = 'E, dd MMM';
  static String hhmma = 'hh:mm a';
  static String month = 'MMMM';
  static String eeeee = 'EEEEE';
  static String eeeDDyyyyhhmma = 'EEE, dd, yyyy | hh:mm a';
  static String yyyyMMddHHmmss = 'yyyy-MM-dd HH:mm:ss';
  static String mMddyyyyhhmmssa = 'MM/dd/yyyy hh:mm:ss a';
}

class FirebaseCollection {
  static String kUser = 'users';
  static String kChat = 'chat';
  static String kFriends = 'friends';
  static String kMessage = 'messages';
}
