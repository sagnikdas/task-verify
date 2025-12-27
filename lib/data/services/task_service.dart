import '../../domain/entities/task.dart';
import '../../domain/entities/task_proof.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/issue_type.dart';
import '../../domain/enums/priority.dart';
import '../repositories/task_repository.dart';
import 'camera_service.dart';
import 'location_service.dart';
import 'otp_service.dart';
import 'dart:io';

class TaskService {
  final TaskRepository _repository;
  final CameraService _cameraService;
  final LocationService _locationService;
  final OtpService _otpService;

  TaskService({
    required TaskRepository repository,
    required CameraService cameraService,
    required LocationService locationService,
    required OtpService otpService,
  })  : _repository = repository,
        _cameraService = cameraService,
        _locationService = locationService,
        _otpService = otpService;

  List<Task> getAllTasks() => _repository.getAllTasks();

  List<Task> getTasksByStaffId(String staffId) =>
      _repository.getTasksByStaffId(staffId);

  Task? getTaskById(String taskId) => _repository.getTaskById(taskId);

  Task createTask({
    required String flatNumber,
    required IssueType issueType,
    required Priority priority,
    required String assignedStaffId,
    String? description,
    String? managerId,
  }) {
    return _repository.createTask(
      flatNumber: flatNumber,
      issueType: issueType,
      priority: priority,
      assignedStaffId: assignedStaffId,
      description: description,
      managerId: managerId,
    );
  }

  Future<Task> startTask(String taskId) async {
    final task = _repository.getTaskById(taskId);
    if (task == null) {
      throw Exception('Task not found');
    }

    if (!task.status.canStart) {
      throw Exception('Task cannot be started');
    }

    // Capture photo
    final photo = await _cameraService.capturePhoto();
    if (photo == null) {
      throw Exception('Photo capture is required');
    }

    // Capture location
    final position = await _locationService.getCurrentLocation();
    if (position == null) {
      throw Exception('Location capture is required');
    }

    // Create arrival proof
    final proof = TaskProof(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      taskId: taskId,
      photoPath: photo.path,
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now(),
      type: ProofType.arrival,
    );

    // Add proof and update status
    _repository.addProof(taskId, proof);
    return _repository.updateTaskStatus(taskId, TaskStatus.inProgress);
  }

  Future<Task> completeTask(
    String taskId, {
    required List<File> photos,
    String? comment,
  }) async {
    final task = _repository.getTaskById(taskId);
    if (task == null) {
      throw Exception('Task not found');
    }

    if (!task.status.canComplete) {
      throw Exception('Task cannot be completed');
    }

    if (photos.isEmpty || photos.length > 3) {
      throw Exception('1-3 photos are required');
    }

    // Capture location
    final position = await _locationService.getCurrentLocation();
    if (position == null) {
      throw Exception('Location capture is required');
    }

    // Create completion proofs
    final proofs = photos.map((photo) {
      return TaskProof(
        id: '${DateTime.now().millisecondsSinceEpoch}_${photo.path}',
        taskId: taskId,
        photoPath: photo.path,
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: DateTime.now(),
        comment: comment,
        type: ProofType.completion,
      );
    }).toList();

    // Add proofs
    for (final proof in proofs) {
      _repository.addProof(taskId, proof);
    }

    // Generate OTP
    final otp = _otpService.generateOtp();
    _repository.setOtp(taskId, otp);

    // Update status and return the updated task
    final updatedTask = _repository.updateTaskStatus(taskId, TaskStatus.completedPendingOtp);
    
    // Get the final task to ensure OTP is included
    return _repository.getTaskById(taskId) ?? updatedTask;
  }

  Task closeTask(String taskId, String enteredOtp) {
    final task = _repository.getTaskById(taskId);
    if (task == null) {
      throw Exception('Task not found');
    }

    if (!task.status.canClose) {
      throw Exception('Task cannot be closed');
    }

    if (task.otp == null) {
      throw Exception('OTP not found for this task');
    }

    final isValid = _otpService.validateOtp(enteredOtp, task.otp!);
    if (!isValid) {
      throw Exception('Invalid OTP');
    }

    return _repository.updateTaskStatus(taskId, TaskStatus.closed);
  }

  List<User> getStaffMembers() => _repository.getStaffMembers();
}

