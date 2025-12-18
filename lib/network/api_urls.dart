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

  // Filters
  static const String filter =
      "/api/LeadReminder/get-stats-with-filters-and-statuses";

  // Leadenums
  static const String leadEnums = "/api/LeadReminder/get-leads-by-statuses";

  static const String reports = "";

  // Add lead
  static const String createLead = "/api/LeadReminder/create-lead";
  // Get All Lead
  static const String getAllLead = "/api/LeadReminder/get-lead-by-id";
  // Update lead
  static const String updateLead = "/api/LeadReminder/update-lead-by-id";
  //Delet Lead
  static const String deletLead = "/api/LeadReminder/delete-lead-by-id";
}
