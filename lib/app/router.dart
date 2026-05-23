import 'package:go_router/go_router.dart';

import '../features/lock_screen/lock_screen.dart';
import '../features/setup_wizard/setup_wizard.dart';
import '../features/patients/patient_list/patient_list_screen.dart';
import '../features/patients/patient_detail/patient_detail_screen.dart';
import '../features/patients/patient_form/patient_form_screen.dart';
import '../features/sessions/session_form/session_form_screen.dart';
import '../features/sessions/session_detail/session_detail_screen.dart';
import '../features/prescriptions/prescription_builder/prescription_builder_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/settings/doctor_profile_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/lock',
  routes: [
    GoRoute(path: '/lock', builder: (ctx, _) => const LockScreen()),
    GoRoute(path: '/setup', builder: (ctx, _) => const SetupWizardScreen()),
    GoRoute(path: '/patients', builder: (ctx, _) => const PatientListScreen()),
    GoRoute(
      path: '/patients/new',
      builder: (ctx, _) => const PatientFormScreen(),
    ),
    GoRoute(
      path: '/patients/:id',
      builder: (ctx, state) =>
          PatientDetailScreen(patientId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/patients/:id/edit',
      builder: (ctx, state) =>
          PatientFormScreen(patientId: state.pathParameters['id']),
    ),
    GoRoute(
      path: '/patients/:patientId/sessions/new',
      builder: (ctx, state) =>
          SessionFormScreen(patientId: state.pathParameters['patientId']!),
    ),
    GoRoute(
      path: '/patients/:patientId/sessions/:sessionId',
      builder: (ctx, state) => SessionDetailScreen(
        patientId: state.pathParameters['patientId']!,
        sessionId: state.pathParameters['sessionId']!,
      ),
    ),
    GoRoute(
      path: '/patients/:patientId/sessions/:sessionId/edit',
      builder: (ctx, state) => SessionFormScreen(
        patientId: state.pathParameters['patientId']!,
        sessionId: state.pathParameters['sessionId'],
      ),
    ),
    GoRoute(
      path: '/patients/:patientId/prescriptions/new',
      builder: (ctx, state) => PrescriptionBuilderScreen(
        patientId: state.pathParameters['patientId']!,
        sessionId: state.uri.queryParameters['sessionId'],
      ),
    ),
    GoRoute(path: '/settings', builder: (ctx, _) => const SettingsScreen()),
    GoRoute(
      path: '/settings/doctor-profile',
      builder: (ctx, _) => const DoctorProfileScreen(),
    ),
  ],
);
