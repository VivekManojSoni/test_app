import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_attendance_usecase.dart';
import '../../domain/usecases/leave_usecases.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/leave_request_entity.dart';
import 'dashboard_states.dart';

class AttendanceCubit extends Cubit<AttendanceState> {
  final GetAttendanceUseCase getAttendanceUseCase;

  AttendanceCubit({required this.getAttendanceUseCase})
    : super(const AttendanceInitial());

  List<AttendanceEntity> _records = [];

  Future<void> loadAll() async {
    emit(const AttendanceLoading());
    final result = await getAttendanceUseCase.executeAll();
    result.fold((f) => emit(AttendanceError(f.message)), (records) {
      _records = records;
      emit(AttendanceLoaded(records));
    });
  }

  Future<void> loadForEmployee(String employeeId) async {
    emit(const AttendanceLoading());
    final result = await getAttendanceUseCase.executeForEmployee(employeeId);
    result.fold((f) => emit(AttendanceError(f.message)), (records) {
      _records = records;
      emit(AttendanceLoaded(records));
    });
  }

  Future<void> updateRecord(AttendanceEntity record) async {
    final result = await getAttendanceUseCase.updateRecord(record);
    result.fold((f) => emit(AttendanceError(f.message)), (updated) {
      _records = _records.map((r) => r.id == updated.id ? updated : r).toList();
      emit(AttendanceUpdateSuccess(_records));
    });
  }
}

class LeaveCubit extends Cubit<LeaveState> {
  final GetLeaveRequestsUseCase getLeaveRequestsUseCase;
  final SubmitLeaveUseCase submitLeaveUseCase;
  final ApproveLeaveUseCase approveLeaveUseCase;
  final RejectLeaveUseCase rejectLeaveUseCase;

  LeaveCubit({
    required this.getLeaveRequestsUseCase,
    required this.submitLeaveUseCase,
    required this.approveLeaveUseCase,
    required this.rejectLeaveUseCase,
  }) : super(const LeaveInitial());

  List<LeaveRequestEntity> _requests = [];

  Future<void> loadAll() async {
    emit(const LeaveLoading());
    final result = await getLeaveRequestsUseCase.executeAll();
    result.fold((f) => emit(LeaveError(f.message)), (requests) {
      _requests = requests;
      emit(LeaveLoaded(requests));
    });
  }

  Future<void> loadForEmployee(String employeeId) async {
    emit(const LeaveLoading());
    final result = await getLeaveRequestsUseCase.executeForEmployee(employeeId);
    result.fold((f) => emit(LeaveError(f.message)), (requests) {
      _requests = requests;
      emit(LeaveLoaded(requests));
    });
  }

  Future<void> submitLeave(LeaveRequestEntity request) async {
    emit(const LeaveLoading());
    final result = await submitLeaveUseCase.execute(request);
    result.fold((f) => emit(LeaveError(f.message)), (newReq) {
      _requests = [..._requests, newReq];
      emit(LeaveOperationSuccess('Leave request submitted!', _requests));
    });
  }

  Future<void> approveLeave(String requestId) async {
    final result = await approveLeaveUseCase.execute(requestId);
    result.fold(
      (f) => emit(LeaveError(f.message)),
      (updated) => _updateAndEmit(updated, 'Leave approved'),
    );
  }

  Future<void> rejectLeave(String requestId) async {
    final result = await rejectLeaveUseCase.execute(requestId);
    result.fold(
      (f) => emit(LeaveError(f.message)),
      (updated) => _updateAndEmit(updated, 'Leave rejected'),
    );
  }

  void _updateAndEmit(LeaveRequestEntity updated, String message) {
    _requests = _requests.map((r) => r.id == updated.id ? updated : r).toList();
    emit(LeaveOperationSuccess(message, _requests));
  }
}
