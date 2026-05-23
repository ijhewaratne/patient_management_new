import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';
import 'database.dart';

const _uuid = Uuid();

class DrugSeeder {
  static Future<void> seedIfEmpty(AppDatabase db) async {
    final count = await db.medicationsDao.countMedications();
    if (count > 0) return;
    for (final d in _drugs) {
      await db.medicationsDao.insertMedication(MedicationsTableCompanion(
        id: Value(_uuid.v4()),
        genericName: Value(d.name),
        localBrandNames: Value(d.brands),
        drugClass: Value(d.drugClass),
        typicalDoseRange: Value(d.doseRange),
        commonFrequencies: Value(d.frequencies),
        isControlled: Value(d.isControlled),
        isCustom: const Value(false),
      ));
    }
  }
}

class _Drug {
  final String name;
  final String brands;
  final String drugClass;
  final String doseRange;
  final String frequencies;
  final bool isControlled;

  const _Drug({
    required this.name,
    this.brands = '[]',
    required this.drugClass,
    this.doseRange = '',
    this.frequencies = '["Once daily","Twice daily","Three times daily"]',
    this.isControlled = false,
  });
}

const List<_Drug> _drugs = [
  // ── Antipsychotics (typical) ─────────────────────────────────────────────
  _Drug(
    name: 'chlorpromazine',
    brands: '["Largactil","Chloractil"]',
    drugClass: 'antipsychotic',
    doseRange: '25–1000 mg',
    frequencies: '["Once daily","Twice daily","Three times daily","Four times daily"]',
  ),
  _Drug(
    name: 'haloperidol',
    brands: '["Haldol","Serenace"]',
    drugClass: 'antipsychotic',
    doseRange: '0.5–20 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'flupentixol',
    brands: '["Depixol","Fluanxol"]',
    drugClass: 'antipsychotic',
    doseRange: '3–18 mg (oral); 20–400 mg/2w (depot)',
    frequencies: '["Once daily","Twice daily","Every 2 weeks (depot)","Every 4 weeks (depot)"]',
  ),
  _Drug(
    name: 'zuclopenthixol',
    brands: '["Clopixol","Clopixol Acuphase","Clopixol Concentrate"]',
    drugClass: 'antipsychotic',
    doseRange: '20–150 mg (oral); 100–400 mg (depot)',
    frequencies: '["Once daily","Twice daily","Every 2 weeks (depot)","Every 4 weeks (depot)"]',
  ),
  _Drug(
    name: 'sulpiride',
    brands: '["Dolmatil","Sulpor"]',
    drugClass: 'antipsychotic',
    doseRange: '200–2400 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  _Drug(
    name: 'trifluoperazine',
    brands: '["Stelazine"]',
    drugClass: 'antipsychotic',
    doseRange: '5–30 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  // ── Antipsychotics (atypical) ────────────────────────────────────────────
  _Drug(
    name: 'quetiapine',
    brands: '["Seroquel","Qutipin","Quetiapine Fumarate"]',
    drugClass: 'antipsychotic',
    doseRange: '25–800 mg',
    frequencies: '["Once daily","Twice daily","At night"]',
  ),
  _Drug(
    name: 'olanzapine',
    brands: '["Zyprexa","Olzap","Olandus"]',
    drugClass: 'antipsychotic',
    doseRange: '5–20 mg',
    frequencies: '["Once daily","At night"]',
  ),
  _Drug(
    name: 'risperidone',
    brands: '["Risperdal","Risnia","Sizodon"]',
    drugClass: 'antipsychotic',
    doseRange: '2–16 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  _Drug(
    name: 'aripiprazole',
    brands: '["Abilify","Arip","Aripiprazole"]',
    drugClass: 'antipsychotic',
    doseRange: '10–30 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'amisulpride',
    brands: '["Solian"]',
    drugClass: 'antipsychotic',
    doseRange: '50–1200 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  _Drug(
    name: 'paliperidone',
    brands: '["Invega","Xeplion (monthly depot)"]',
    drugClass: 'antipsychotic',
    doseRange: '3–12 mg (oral)',
    frequencies: '["Once daily","Every 4 weeks (depot)"]',
  ),
  _Drug(
    name: 'cariprazine',
    brands: '["Reagila"]',
    drugClass: 'antipsychotic',
    doseRange: '1.5–6 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'clozapine',
    brands: '["Clozaril","Denzapine","Zaponex"]',
    drugClass: 'antipsychotic',
    doseRange: '12.5–900 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
    isControlled: true,
  ),
  // ── Mood Stabilisers ─────────────────────────────────────────────────────
  _Drug(
    name: 'lithium carbonate',
    brands: '["Camcolit","Priadel","Liskonum","Lithobid"]',
    drugClass: 'mood_stabiliser',
    doseRange: '400–2000 mg (target serum 0.6–1.0 mmol/L)',
    frequencies: '["Once daily","Twice daily"]',
  ),
  _Drug(
    name: 'sodium valproate',
    brands: '["Epilim","Valpro","Depakote","Valprol CR"]',
    drugClass: 'mood_stabiliser',
    doseRange: '500–2500 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'carbamazepine',
    brands: '["Tegretol","Carbagen","Epitol"]',
    drugClass: 'mood_stabiliser',
    doseRange: '200–1600 mg',
    frequencies: '["Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'lamotrigine',
    brands: '["Lamictal","Lamotral"]',
    drugClass: 'mood_stabiliser',
    doseRange: '25–400 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  // ── Antidepressants (SSRI) ───────────────────────────────────────────────
  _Drug(
    name: 'sertraline',
    brands: '["Zoloft","Lustral","Sertad"]',
    drugClass: 'antidepressant',
    doseRange: '50–200 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'fluoxetine',
    brands: '["Prozac","Oxactin"]',
    drugClass: 'antidepressant',
    doseRange: '20–80 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'escitalopram',
    brands: '["Cipralex","Lexapro","Estatix"]',
    drugClass: 'antidepressant',
    doseRange: '10–20 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'citalopram',
    brands: '["Cipramil","Celexa"]',
    drugClass: 'antidepressant',
    doseRange: '20–40 mg',
    frequencies: '["Once daily"]',
  ),
  _Drug(
    name: 'paroxetine',
    brands: '["Paxil","Seroxat"]',
    drugClass: 'antidepressant',
    doseRange: '20–60 mg',
    frequencies: '["Once daily"]',
  ),
  // ── Antidepressants (SNRI) ───────────────────────────────────────────────
  _Drug(
    name: 'venlafaxine',
    brands: '["Effexor XL","Depefex XL","Vensir XL"]',
    drugClass: 'antidepressant',
    doseRange: '75–375 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  _Drug(
    name: 'duloxetine',
    brands: '["Cymbalta","Yentreve","Duloxat"]',
    drugClass: 'antidepressant',
    doseRange: '60–120 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  // ── Antidepressants (TCA) ────────────────────────────────────────────────
  _Drug(
    name: 'amitriptyline',
    brands: '["Tryptizol","Elavil"]',
    drugClass: 'antidepressant',
    doseRange: '25–200 mg',
    frequencies: '["Once daily","Twice daily","Three times daily","At night"]',
  ),
  _Drug(
    name: 'clomipramine',
    brands: '["Anafranil"]',
    drugClass: 'antidepressant',
    doseRange: '25–250 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'dosulepin',
    brands: '["Prothiaden"]',
    drugClass: 'antidepressant',
    doseRange: '75–225 mg',
    frequencies: '["Once daily","Three times daily","At night"]',
  ),
  _Drug(
    name: 'doxepin',
    brands: '["Sinequan","Xepin"]',
    drugClass: 'antidepressant',
    doseRange: '30–300 mg',
    frequencies: '["Once daily","Three times daily","At night"]',
  ),
  _Drug(
    name: 'imipramine',
    brands: '["Tofranil"]',
    drugClass: 'antidepressant',
    doseRange: '25–300 mg',
    frequencies: '["Once daily","Three times daily"]',
  ),
  // ── Antidepressants (NaSSA/Other) ────────────────────────────────────────
  _Drug(
    name: 'mirtazapine',
    brands: '["Remeron","Zispin","Avanza"]',
    drugClass: 'antidepressant',
    doseRange: '15–45 mg',
    frequencies: '["Once daily","At night"]',
  ),
  _Drug(
    name: 'trazodone',
    brands: '["Molipaxin","Desyrel"]',
    drugClass: 'antidepressant',
    doseRange: '150–600 mg',
    frequencies: '["Once daily","Twice daily","Three times daily","At night"]',
  ),
  _Drug(
    name: 'bupropion',
    brands: '["Wellbutrin","Zyban"]',
    drugClass: 'antidepressant',
    doseRange: '150–450 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
  // ── Benzodiazepines ──────────────────────────────────────────────────────
  _Drug(
    name: 'diazepam',
    brands: '["Valium","Diazemuls","Diazepam RecTubes","Stesolid"]',
    drugClass: 'benzodiazepine',
    doseRange: '2–30 mg',
    frequencies: '["Once daily","Twice daily","Three times daily","As required"]',
    isControlled: true,
  ),
  _Drug(
    name: 'lorazepam',
    brands: '["Ativan"]',
    drugClass: 'benzodiazepine',
    doseRange: '0.5–4 mg',
    frequencies: '["Once daily","Twice daily","Three times daily","As required"]',
    isControlled: true,
  ),
  _Drug(
    name: 'clonazepam',
    brands: '["Klonopin","Rivotril"]',
    drugClass: 'benzodiazepine',
    doseRange: '0.5–20 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
    isControlled: true,
  ),
  _Drug(
    name: 'alprazolam',
    brands: '["Xanax","Alprax"]',
    drugClass: 'benzodiazepine',
    doseRange: '0.25–4 mg',
    frequencies: '["Twice daily","Three times daily","As required"]',
    isControlled: true,
  ),
  _Drug(
    name: 'chlordiazepoxide',
    brands: '["Librium"]',
    drugClass: 'benzodiazepine',
    doseRange: '10–100 mg',
    frequencies: '["Three times daily","Four times daily"]',
    isControlled: true,
  ),
  _Drug(
    name: 'nitrazepam',
    brands: '["Mogadon"]',
    drugClass: 'benzodiazepine',
    doseRange: '5–10 mg',
    frequencies: '["At night"]',
    isControlled: true,
  ),
  _Drug(
    name: 'temazepam',
    brands: '["Restoril","Normison"]',
    drugClass: 'benzodiazepine',
    doseRange: '10–40 mg',
    frequencies: '["At night"]',
    isControlled: true,
  ),
  _Drug(
    name: 'lormetazepam',
    brands: '["Noctamid","Dormagen"]',
    drugClass: 'benzodiazepine',
    doseRange: '0.5–2 mg',
    frequencies: '["At night"]',
    isControlled: true,
  ),
  // ── Sedatives / Hypnotics ─────────────────────────────────────────────────
  _Drug(
    name: 'zopiclone',
    brands: '["Zimovane","Imovane"]',
    drugClass: 'sedative_hypnotic',
    doseRange: '3.75–7.5 mg',
    frequencies: '["At night"]',
    isControlled: true,
  ),
  _Drug(
    name: 'zolpidem',
    brands: '["Ambien","Stilnoct"]',
    drugClass: 'sedative_hypnotic',
    doseRange: '5–10 mg',
    frequencies: '["At night"]',
    isControlled: true,
  ),
  _Drug(
    name: 'chloral hydrate',
    brands: '[]',
    drugClass: 'sedative_hypnotic',
    doseRange: '0.5–2 g',
    frequencies: '["At night","As required"]',
    isControlled: true,
  ),
  _Drug(
    name: 'cloral betaine',
    brands: '[]',
    drugClass: 'sedative_hypnotic',
    doseRange: '1–2 g',
    frequencies: '["At night"]',
  ),
  _Drug(
    name: 'clomethiazole',
    brands: '["Heminevrin"]',
    drugClass: 'sedative_hypnotic',
    doseRange: '192–384 mg',
    frequencies: '["Three times daily","At night"]',
    isControlled: true,
  ),
  _Drug(
    name: 'melatonin',
    brands: '["Circadin","Slenyto"]',
    drugClass: 'other',
    doseRange: '2–10 mg',
    frequencies: '["At night"]',
  ),
  // ── Anxiolytics (non-BZD) ────────────────────────────────────────────────
  _Drug(
    name: 'buspirone',
    brands: '["Buspar"]',
    drugClass: 'anxiolytic',
    doseRange: '15–60 mg',
    frequencies: '["Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'pregabalin',
    brands: '["Lyrica","Alzain"]',
    drugClass: 'anxiolytic',
    doseRange: '150–600 mg',
    frequencies: '["Twice daily","Three times daily"]',
    isControlled: true,
  ),
  _Drug(
    name: 'gabapentin',
    brands: '["Neurontin","Gabapin"]',
    drugClass: 'anxiolytic',
    doseRange: '300–3600 mg',
    frequencies: '["Three times daily"]',
    isControlled: true,
  ),
  // ── Antihistamines (used in psychiatry) ──────────────────────────────────
  _Drug(
    name: 'diphenhydramine',
    brands: '["Benadryl","Nytol"]',
    drugClass: 'antihistamine',
    doseRange: '25–50 mg',
    frequencies: '["At night","As required"]',
  ),
  _Drug(
    name: 'hydroxyzine',
    brands: '["Atarax","Vistaril"]',
    drugClass: 'antihistamine',
    doseRange: '25–100 mg',
    frequencies: '["Three times daily","Four times daily","At night"]',
  ),
  _Drug(
    name: 'promethazine',
    brands: '["Phenergan"]',
    drugClass: 'antihistamine',
    doseRange: '25–100 mg',
    frequencies: '["Once daily","Twice daily","At night"]',
  ),
  // ── Anticholinergics (used for EPS) ──────────────────────────────────────
  _Drug(
    name: 'procyclidine',
    brands: '["Kemadrin"]',
    drugClass: 'anticholinergic',
    doseRange: '7.5–30 mg',
    frequencies: '["Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'orphenadrine',
    brands: '["Disipal"]',
    drugClass: 'anticholinergic',
    doseRange: '150–400 mg',
    frequencies: '["Three times daily"]',
  ),
  // ── Other ─────────────────────────────────────────────────────────────────
  _Drug(
    name: 'propranolol',
    brands: '["Inderal"]',
    drugClass: 'other',
    doseRange: '40–320 mg',
    frequencies: '["Twice daily","Three times daily"]',
  ),
  _Drug(
    name: 'modafinil',
    brands: '["Provigil","Modalert"]',
    drugClass: 'other',
    doseRange: '100–400 mg',
    frequencies: '["Once daily"]',
    isControlled: true,
  ),
  _Drug(
    name: 'methylphenidate',
    brands: '["Ritalin","Concerta","Equasym"]',
    drugClass: 'other',
    doseRange: '5–60 mg',
    frequencies: '["Once daily","Twice daily","Three times daily"]',
    isControlled: true,
  ),
  _Drug(
    name: 'atomoxetine',
    brands: '["Strattera"]',
    drugClass: 'other',
    doseRange: '18–100 mg',
    frequencies: '["Once daily","Twice daily"]',
  ),
];
