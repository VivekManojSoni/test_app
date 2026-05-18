class AppConstants {
  AppConstants._();

  // User Roles
  static const String roleAdmin = 'Admin';
  static const String roleEmployee = 'Employee';
  static const String roleManager = 'Manager';

  static const List<String> roles = [roleAdmin, roleManager, roleEmployee];

  // Departments
  static const String deptEngineering = 'Engineering';
  static const String deptHR = 'Human Resources';
  static const String deptSales = 'Sales';
  static const String deptFinance = 'Finance';
  static const String deptMarketing = 'Marketing';
  static const String deptOperations = 'Operations';

  static const List<String> departments = [
    deptEngineering,
    deptHR,
    deptSales,
    deptFinance,
    deptMarketing,
    deptOperations,
  ];

  // Leave Types
  static const String leaveAnnual = 'Annual Leave';
  static const String leaveSick = 'Sick Leave';
  static const String leaveMaternity = 'Maternity Leave';
  static const String leavePaternity = 'Paternity Leave';
  static const String leaveUnpaid = 'Unpaid Leave';

  static const List<String> leaveTypes = [
    leaveAnnual,
    leaveSick,
    leaveMaternity,
    leavePaternity,
    leaveUnpaid,
  ];

  // Leave / Employee Status
  static const String statusActive = 'Active';
  static const String statusInactive = 'Inactive';
  static const String statusOnLeave = 'On Leave';

  // Leave Request Status
  static const String leaveStatusPending = 'Pending';
  static const String leaveStatusApproved = 'Approved';
  static const String leaveStatusRejected = 'Rejected';

  // Task Status
  static const String taskPending = 'Pending';
  static const String taskInProgress = 'In Progress';
  static const String taskCompleted = 'Completed';

  // Attendance Status
  static const String attendancePresent = 'Present';
  static const String attendanceAbsent = 'Absent';
  static const String attendanceLate = 'Late';
  static const String attendanceOnLeave = 'On Leave';
}
