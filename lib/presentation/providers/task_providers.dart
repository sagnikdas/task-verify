import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/services/camera_service.dart';
import '../../data/services/location_service.dart';
import '../../data/services/otp_service.dart';
import '../../data/services/task_service.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/user.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository();
});

final cameraServiceProvider = Provider<CameraService>((ref) {
  return CameraService();
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

final otpServiceProvider = Provider<OtpService>((ref) {
  return OtpService();
});

final taskServiceProvider = Provider<TaskService>((ref) {
  return TaskService(
    repository: ref.watch(taskRepositoryProvider),
    cameraService: ref.watch(cameraServiceProvider),
    locationService: ref.watch(locationServiceProvider),
    otpService: ref.watch(otpServiceProvider),
  );
});

final allTasksProvider = FutureProvider<List<Task>>((ref) async {
  final service = ref.watch(taskServiceProvider);
  return service.getAllTasks();
});

final staffMembersProvider = FutureProvider<List<User>>((ref) async {
  final service = ref.watch(taskServiceProvider);
  return service.getStaffMembers();
});

