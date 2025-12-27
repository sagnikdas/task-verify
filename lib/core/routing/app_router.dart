import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/manager/manager_dashboard.dart';
import '../../presentation/screens/manager/create_task_screen.dart';
import '../../presentation/screens/manager/task_detail_screen.dart';
import '../../presentation/screens/staff/staff_task_list_screen.dart';
import '../../presentation/screens/staff/start_task_screen.dart';
import '../../presentation/screens/staff/complete_task_screen.dart';
import '../../presentation/screens/staff/otp_verification_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/manager/dashboard',
      builder: (context, state) => const ManagerDashboard(),
    ),
    GoRoute(
      path: '/manager/create-task',
      builder: (context, state) => const CreateTaskScreen(),
    ),
    GoRoute(
      path: '/manager/task-detail/:taskId',
      builder: (context, state) {
        final taskId = state.pathParameters['taskId']!;
        return TaskDetailScreen(taskId: taskId);
      },
    ),
    GoRoute(
      path: '/staff/tasks',
      builder: (context, state) => const StaffTaskListScreen(),
    ),
    GoRoute(
      path: '/staff/start-task/:taskId',
      builder: (context, state) {
        final taskId = state.pathParameters['taskId']!;
        return StartTaskScreen(taskId: taskId);
      },
    ),
    GoRoute(
      path: '/staff/complete-task/:taskId',
      builder: (context, state) {
        final taskId = state.pathParameters['taskId']!;
        return CompleteTaskScreen(taskId: taskId);
      },
    ),
    GoRoute(
      path: '/staff/otp-verification/:taskId',
      builder: (context, state) {
        final taskId = state.pathParameters['taskId']!;
        return OtpVerificationScreen(taskId: taskId);
      },
    ),
  ],
);

