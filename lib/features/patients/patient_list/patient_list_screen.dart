import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/database/database_provider.dart';
import '../../../shared/utils/date_utils.dart';

final _patientsProvider = StreamProvider<List<Patient>>((ref) {
  return ref.watch(databaseProvider)!.patientsDao.watchActivePatients();
});

class PatientListScreen extends ConsumerStatefulWidget {
  const PatientListScreen({super.key});

  @override
  ConsumerState<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends ConsumerState<PatientListScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final patientsAsync = ref.watch(_patientsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchBar(
              hintText: 'Search patients…',
              leading: const Icon(Icons.search),
              onChanged: (q) => setState(() => _searchQuery = q),
            ),
          ),
          Expanded(
            child: patientsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (patients) {
                final filtered = _searchQuery.isEmpty
                    ? patients
                    : patients
                        .where((p) => p.fullName
                            .toLowerCase()
                            .contains(_searchQuery.toLowerCase()))
                        .toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_outline,
                            size: 64,
                            color: Theme.of(context)
                                .colorScheme
                                .outlineVariant),
                        const SizedBox(height: 16),
                        Text(_searchQuery.isEmpty
                            ? 'No patients yet'
                            : 'No results'),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemCount: filtered.length,
                  separatorBuilder: (ctx, _) => const SizedBox(height: 4),
                  itemBuilder: (_, i) {
                    final p = filtered[i];
                    return _PatientTile(patient: p);
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/patients/new'),
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('New Patient'),
      ),
    );
  }
}

class _PatientTile extends StatelessWidget {
  final Patient patient;
  const _PatientTile({required this.patient});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final age = patient.dateOfBirth != null
        ? '${ageFromDob(patient.dateOfBirth!)} yrs'
        : '';
    final genderLabel = switch (patient.gender) {
      'M' => 'Male',
      'F' => 'Female',
      _ => 'Other',
    };

    return Card(
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: cs.primaryContainer,
          child: Text(
            patient.fullName.isNotEmpty
                ? patient.fullName[0].toUpperCase()
                : '?',
            style: TextStyle(color: cs.onPrimaryContainer),
          ),
        ),
        title: Text(patient.fullName),
        subtitle: Text([patient.displayId, age, genderLabel]
            .where((s) => s.isNotEmpty)
            .join(' · ')),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/patients/${patient.id}'),
      ),
    );
  }
}
