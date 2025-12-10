class ApiUrls {
  static const String BaseUrl = "https://leadshr.hostinger.bitscollision.net";

  // login
  static const String login = "/api/Auth/login";
  // register
  static const String register = "/api/Auth/register-user";

  // register employee
  static const String registerEmployee = "/api/Employee/register-employee";

  // verify email forgot pass
  static const String verifyEmail = "/api/Auth/verify-email";
  // change password
  static const String changePassword = "/api/Auth/change-password";

  // Follow Up
  static const String getFollowUp =
      "/api/LeadReminder/get-all-reminders-with-filters-and-status";

  static const String reports = "";
}
