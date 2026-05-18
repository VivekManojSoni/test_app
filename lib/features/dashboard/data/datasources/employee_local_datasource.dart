import 'package:uuid/uuid.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/employee_entity.dart';
import '../../domain/entities/leave_request_entity.dart';
import '../../domain/entities/payroll_entity.dart';
import '../../domain/entities/task_entity.dart';

class EmployeeLocalDataSource {
  static const _uuid = Uuid();

  // --- EMPLOYEES ---
  final List<EmployeeEntity> _employees = [
    const EmployeeEntity(
      id: 'emp-001',
      name: 'John Doe',
      employeeId: 'EMP-2026-001',
      department: 'Engineering',
      role: 'Employee',
      email: 'john.doe@company.com',
      phone: '+1 234 567 8900',
      status: 'Active',
    ),
    const EmployeeEntity(
      id: 'emp-002',
      name: 'Jane Smith',
      employeeId: 'EMP-2026-002',
      department: 'Human Resources',
      role: 'Manager',
      email: 'jane.smith@company.com',
      phone: '+1 234 567 8901',
      status: 'Active',
    ),
    const EmployeeEntity(
      id: 'emp-003',
      name: 'Michael Brown',
      employeeId: 'EMP-2026-003',
      department: 'Sales',
      role: 'Employee',
      email: 'michael.brown@company.com',
      phone: '+1 234 567 8902',
      status: 'On Leave',
    ),
    const EmployeeEntity(
      id: 'emp-004',
      name: 'Sarah Connor',
      employeeId: 'EMP-2026-004',
      department: 'Finance',
      role: 'Employee',
      email: 'sarah.connor@company.com',
      phone: '+1 234 567 8903',
      status: 'Active',
    ),
    const EmployeeEntity(
      id: 'emp-005',
      name: 'David Lee',
      employeeId: 'EMP-2026-005',
      department: 'Marketing',
      role: 'Employee',
      email: 'david.lee@company.com',
      phone: '+1 234 567 8904',
      status: 'Active',
    ),
  ];

  final List<AttendanceEntity> _attendance = [
    AttendanceEntity(
      id: 'att-001',
      employeeId: 'emp-001',
      employeeName: 'John Doe',
      date: DateTime(2026, 5, 18),
      checkIn: '09:00 AM',
      checkOut: '--:--',
      status: 'Present',
    ),
    AttendanceEntity(
      id: 'att-002',
      employeeId: 'emp-001',
      employeeName: 'John Doe',
      date: DateTime(2026, 5, 17),
      checkIn: '08:55 AM',
      checkOut: '05:30 PM',
      status: 'Present',
    ),
    AttendanceEntity(
      id: 'att-003',
      employeeId: 'emp-001',
      employeeName: 'John Doe',
      date: DateTime(2026, 5, 15),
      checkIn: '--:--',
      checkOut: '--:--',
      status: 'Absent',
    ),
    AttendanceEntity(
      id: 'att-004',
      employeeId: 'emp-002',
      employeeName: 'Jane Smith',
      date: DateTime(2026, 5, 18),
      checkIn: '08:30 AM',
      checkOut: '--:--',
      status: 'Present',
    ),
    AttendanceEntity(
      id: 'att-005',
      employeeId: 'emp-003',
      employeeName: 'Michael Brown',
      date: DateTime(2026, 5, 18),
      checkIn: '--:--',
      checkOut: '--:--',
      status: 'On Leave',
    ),
    AttendanceEntity(
      id: 'att-006',
      employeeId: 'emp-004',
      employeeName: 'Sarah Connor',
      date: DateTime(2026, 5, 18),
      checkIn: '10:05 AM',
      checkOut: '--:--',
      status: 'Late',
    ),
    AttendanceEntity(
      id: 'att-007',
      employeeId: 'emp-005',
      employeeName: 'David Lee',
      date: DateTime(2026, 5, 18),
      checkIn: '09:10 AM',
      checkOut: '06:00 PM',
      status: 'Present',
    ),
  ];

  final List<LeaveRequestEntity> _leaveRequests = [
    LeaveRequestEntity(
      id: 'leave-001',
      employeeId: 'emp-003',
      employeeName: 'Michael Brown',
      department: 'Sales',
      leaveType: 'Annual Leave',
      startDate: DateTime(2026, 5, 20),
      endDate: DateTime(2026, 5, 25),
      reason: 'Family Vacation',
      status: 'Pending',
    ),
    LeaveRequestEntity(
      id: 'leave-002',
      employeeId: 'emp-001',
      employeeName: 'John Doe',
      department: 'Engineering',
      leaveType: 'Sick Leave',
      startDate: DateTime(2026, 5, 15),
      endDate: DateTime(2026, 5, 15),
      reason: 'Not feeling well',
      status: 'Approved',
    ),
    LeaveRequestEntity(
      id: 'leave-003',
      employeeId: 'emp-004',
      employeeName: 'Sarah Connor',
      department: 'Finance',
      leaveType: 'Annual Leave',
      startDate: DateTime(2026, 6, 1),
      endDate: DateTime(2026, 6, 5),
      reason: 'Personal trip',
      status: 'Pending',
    ),
  ];

  final List<TaskEntity> _tasks = [
    const TaskEntity(
      id: 'task-001',
      employeeId: 'emp-001',
      title: 'Update Login UI',
      description: 'Redesign the login page with new branding guidelines.',
      deadline: 'Today',
      status: 'In Progress',
      progress: 0.6,
    ),
    const TaskEntity(
      id: 'task-002',
      employeeId: 'emp-001',
      title: 'Integrate Dashboard API',
      description: 'Connect the dashboard to the backend REST API.',
      deadline: 'May 20, 2026',
      status: 'Pending',
      progress: 0.1,
    ),
    const TaskEntity(
      id: 'task-003',
      employeeId: 'emp-001',
      title: 'Write Unit Tests',
      description: 'Cover all use cases with unit tests.',
      deadline: 'May 15, 2026',
      status: 'Completed',
      progress: 1.0,
    ),
    const TaskEntity(
      id: 'task-004',
      employeeId: 'emp-002',
      title: 'Onboarding New Hires',
      description: 'Prepare onboarding materials for Q2 hires.',
      deadline: 'May 22, 2026',
      status: 'In Progress',
      progress: 0.4,
    ),
  ];

  final List<PayrollEntity> _payroll = [
    const PayrollEntity(
      id: 'pay-001',
      employeeId: 'emp-001',
      month: 'April 2026',
      grossSalary: 5000.00,
      deductions: 750.00,
      netSalary: 4250.00,
    ),
    const PayrollEntity(
      id: 'pay-002',
      employeeId: 'emp-001',
      month: 'March 2026',
      grossSalary: 5000.00,
      deductions: 750.00,
      netSalary: 4250.00,
    ),
    const PayrollEntity(
      id: 'pay-003',
      employeeId: 'emp-001',
      month: 'February 2026',
      grossSalary: 4800.00,
      deductions: 720.00,
      netSalary: 4080.00,
    ),
  ];

  Future<List<EmployeeEntity>> getAllEmployees() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_employees);
  }

  Future<EmployeeEntity> getEmployeeById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _employees.firstWhere((e) => e.id == id);
    } catch (_) {
      throw Exception('Employee not found');
    }
  }

  Future<EmployeeEntity> addEmployee(EmployeeEntity employee) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newEmployee = employee.copyWith(id: _uuid.v4());
    _employees.add(newEmployee);
    return newEmployee;
  }

  Future<EmployeeEntity> updateEmployee(EmployeeEntity employee) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _employees.indexWhere((e) => e.id == employee.id);
    if (index == -1) throw Exception('Employee not found');
    _employees[index] = employee;
    return employee;
  }

  Future<void> deleteEmployee(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _employees.removeWhere((e) => e.id == id);
  }

  Future<List<AttendanceEntity>> getAttendanceRecords() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_attendance);
  }

  Future<List<AttendanceEntity>> getAttendanceForEmployee(
    String employeeId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _attendance.where((a) => a.employeeId == employeeId).toList();
  }

  Future<AttendanceEntity> updateAttendance(AttendanceEntity record) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _attendance.indexWhere((a) => a.id == record.id);
    if (index == -1) {
      _attendance.add(record);
      return record;
    }
    _attendance[index] = record;
    return record;
  }

  Future<List<LeaveRequestEntity>> getAllLeaveRequests() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_leaveRequests);
  }

  Future<List<LeaveRequestEntity>> getLeaveRequestsForEmployee(
    String employeeId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _leaveRequests.where((l) => l.employeeId == employeeId).toList();
  }

  Future<LeaveRequestEntity> submitLeaveRequest(
    LeaveRequestEntity request,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newReq = request.copyWith(id: _uuid.v4(), status: 'Pending');
    _leaveRequests.add(newReq);
    return newReq;
  }

  Future<LeaveRequestEntity> updateLeaveStatus(
    String requestId,
    String status,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _leaveRequests.indexWhere((l) => l.id == requestId);
    if (index == -1) throw Exception('Leave request not found');
    final updated = _leaveRequests[index].copyWith(status: status);
    _leaveRequests[index] = updated;
    return updated;
  }

  Future<List<TaskEntity>> getTasksForEmployee(String employeeId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _tasks.where((t) => t.employeeId == employeeId).toList();
  }

  Future<TaskEntity> updateTask(TaskEntity task) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) throw Exception('Task not found');
    _tasks[index] = task;
    return task;
  }

  Future<List<PayrollEntity>> getPayrollForEmployee(String employeeId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _payroll.where((p) => p.employeeId == employeeId).toList();
  }
}
