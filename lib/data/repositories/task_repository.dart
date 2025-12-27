import '../../domain/entities/task.dart';
import '../../domain/entities/user.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/issue_type.dart';
import '../../domain/enums/priority.dart';
import '../../domain/enums/user_role.dart';
import '../../domain/entities/task_proof.dart';
import 'package:uuid/uuid.dart';

class TaskRepository {
  final List<Task> _tasks = [];
  final List<User> _staffMembers = [];
  final Uuid _uuid = const Uuid();

  TaskRepository() {
    _initializeMockData();
  }

  void _initializeMockData() {
    // Mock staff members
    _staffMembers.addAll([
      User(id: 'staff1', name: 'John Electrician', role: UserRole.staff),
      User(id: 'staff2', name: 'Mike Plumber', role: UserRole.staff),
      User(id: 'staff3', name: 'Sarah Housekeeping', role: UserRole.staff),
    ]);

    // Mock tasks
    _tasks.addAll([
      Task(
        id: _uuid.v4(),
        flatNumber: 'A-101',
        issueType: IssueType.electrical,
        priority: Priority.high,
        status: TaskStatus.assigned,
        assignedStaffId: 'staff1',
        assignedStaffName: 'John Electrician',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Task(
        id: _uuid.v4(),
        flatNumber: 'B-205',
        issueType: IssueType.plumbing,
        priority: Priority.medium,
        status: TaskStatus.inProgress,
        assignedStaffId: 'staff2',
        assignedStaffName: 'Mike Plumber',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        startedAt: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      Task(
        id: _uuid.v4(),
        flatNumber: 'C-301',
        issueType: IssueType.housekeeping,
        priority: Priority.low,
        status: TaskStatus.completedPendingOtp,
        assignedStaffId: 'staff3',
        assignedStaffName: 'Sarah Housekeeping',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        startedAt: DateTime.now().subtract(const Duration(days: 1)),
        completedAt: DateTime.now().subtract(const Duration(hours: 2)),
        otp: '123456',
      ),
    ]);
  }

  List<Task> getAllTasks() {
    return List.unmodifiable(_tasks);
  }

  List<Task> getTasksByStaffId(String staffId) {
    return _tasks.where((task) => task.assignedStaffId == staffId).toList();
  }

  Task? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  Task createTask({
    required String flatNumber,
    required IssueType issueType,
    required Priority priority,
    required String assignedStaffId,
    String? description,
    String? managerId,
  }) {
    final staff = _staffMembers.firstWhere(
      (s) => s.id == assignedStaffId,
      orElse: () => _staffMembers.first,
    );

    final task = Task(
      id: _uuid.v4(),
      flatNumber: flatNumber,
      issueType: issueType,
      priority: priority,
      status: TaskStatus.assigned,
      assignedStaffId: assignedStaffId,
      assignedStaffName: staff.name,
      managerId: managerId,
      createdAt: DateTime.now(),
      description: description,
    );

    _tasks.add(task);
    return task;
  }

  Task updateTaskStatus(String taskId, TaskStatus newStatus) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) {
      throw Exception('Task not found');
    }

    final task = _tasks[index];
    Task updatedTask;

    switch (newStatus) {
      case TaskStatus.inProgress:
        updatedTask = task.copyWith(
          status: newStatus,
          startedAt: DateTime.now(),
        );
        break;
      case TaskStatus.completedPendingOtp:
        updatedTask = task.copyWith(
          status: newStatus,
          completedAt: DateTime.now(),
        );
        break;
      case TaskStatus.closed:
        updatedTask = task.copyWith(
          status: newStatus,
          closedAt: DateTime.now(),
        );
        break;
      default:
        updatedTask = task.copyWith(status: newStatus);
    }

    _tasks[index] = updatedTask;
    return updatedTask;
  }

  Task addProof(String taskId, TaskProof proof) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) {
      throw Exception('Task not found');
    }

    final task = _tasks[index];
    final updatedProofs = [...task.proofs, proof];
    final updatedTask = task.copyWith(proofs: updatedProofs);

    _tasks[index] = updatedTask;
    return updatedTask;
  }

  Task setOtp(String taskId, String otp) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) {
      throw Exception('Task not found');
    }

    final task = _tasks[index];
    final updatedTask = task.copyWith(otp: otp);

    _tasks[index] = updatedTask;
    return updatedTask;
  }

  List<User> getStaffMembers() {
    return List.unmodifiable(_staffMembers);
  }
}

