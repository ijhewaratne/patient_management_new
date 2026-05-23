import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../core/database/database.dart';
import '../../shared/utils/date_utils.dart';

class PrescriptionPdfItem {
  final String genericName;
  final String brand;
  final String dose;
  final String frequency;
  final int durationDays;
  final String quantity;
  final String instructions;

  const PrescriptionPdfItem({
    required this.genericName,
    required this.brand,
    required this.dose,
    required this.frequency,
    required this.durationDays,
    required this.quantity,
    required this.instructions,
  });
}

// Trilingual label sets for the printed prescription
class _Labels {
  final String date;
  final String patient;
  final String refNo;
  final String dob;
  final String age;
  final String yrs;
  final String days;
  final String signature;

  const _Labels({
    required this.date,
    required this.patient,
    required this.refNo,
    required this.dob,
    required this.age,
    required this.yrs,
    required this.days,
    required this.signature,
  });

  static const en = _Labels(
    date: 'Date',
    patient: 'Patient',
    refNo: 'Ref. No.',
    dob: 'DOB',
    age: 'Age',
    yrs: 'yrs',
    days: 'days',
    signature: 'Signature',
  );

  static const si = _Labels(
    date: 'දිනය',
    patient: 'රෝගියා',
    refNo: 'යොමු අංකය',
    dob: 'උපන් දිනය',
    age: 'වයස',
    yrs: 'අවු.',
    days: 'දින',
    signature: 'අත්සන',
  );

  static const ta = _Labels(
    date: 'தேதி',
    patient: 'நோயாளி',
    refNo: 'Ref. எண்',
    dob: 'பிறந்த தேதி',
    age: 'வயது',
    yrs: 'ஆண்டு',
    days: 'நாட்கள்',
    signature: 'கையெழுத்து',
  );
}

class PrescriptionPdf {
  static Future<void> printPrescription({
    required DoctorProfile doctor,
    required Patient patient,
    required String prescriptionId,
    required DateTime issuedDate,
    required List<PrescriptionPdfItem> items,
    String notes = '',
    String language = 'en',
  }) async {
    // Load a font that covers the target script; fall back to built-in if offline.
    pw.Font? scriptFont;
    try {
      if (language == 'si') {
        scriptFont = await PdfGoogleFonts.notoSansSinhalaRegular();
      } else if (language == 'ta') {
        scriptFont = await PdfGoogleFonts.notoSansTamilRegular();
      }
    } catch (_) {
      // Offline or font unavailable — the built-in Helvetica handles Latin only.
      // Script characters will render as fallback glyphs; acceptable degradation.
    }

    final labels = language == 'si'
        ? _Labels.si
        : language == 'ta'
            ? _Labels.ta
            : _Labels.en;

    final doc = pw.Document();

    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.a5,
      margin: const pw.EdgeInsets.all(24),
      build: (ctx) => _buildPage(
        ctx,
        doctor: doctor,
        patient: patient,
        prescriptionId: prescriptionId,
        issuedDate: issuedDate,
        items: items,
        notes: notes,
        labels: labels,
        scriptFont: scriptFont,
      ),
    ));

    await Printing.layoutPdf(
      onLayout: (_) => doc.save(),
      name: 'Prescription_${patient.displayId}_${formatDate(issuedDate)}',
    );
  }

  static pw.Widget _buildPage(
    pw.Context ctx, {
    required DoctorProfile doctor,
    required Patient patient,
    required String prescriptionId,
    required DateTime issuedDate,
    required List<PrescriptionPdfItem> items,
    required String notes,
    required _Labels labels,
    pw.Font? scriptFont,
  }) {
    pw.TextStyle base(double size,
            {pw.FontWeight weight = pw.FontWeight.normal}) =>
        pw.TextStyle(
          fontSize: size,
          fontWeight: weight,
          font: scriptFont,
        );

    final titleStyle = base(13, weight: pw.FontWeight.bold);
    final headerStyle = base(10);
    final labelStyle = base(9, weight: pw.FontWeight.bold);
    final bodyStyle = base(9);
    final smallStyle = base(8);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Clinic / doctor header
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (doctor.clinicName.isNotEmpty)
                  pw.Text(doctor.clinicName, style: titleStyle),
                pw.Text(doctor.fullName,
                    style: base(11, weight: pw.FontWeight.bold)),
                if (doctor.qualifications.isNotEmpty)
                  pw.Text(doctor.qualifications, style: headerStyle),
                pw.Text('SLMC Reg. No.: ${doctor.slmcRegistrationNo}',
                    style: headerStyle),
                if (doctor.clinicPhone.isNotEmpty)
                  pw.Text('Tel: ${doctor.clinicPhone}', style: headerStyle),
              ],
            ),
            pw.Text('${labels.date}: ${formatDate(issuedDate)}',
                style: headerStyle),
          ],
        ),
        if (doctor.clinicAddress.isNotEmpty)
          pw.Text(doctor.clinicAddress, style: smallStyle),

        pw.SizedBox(height: 8),
        pw.Divider(),
        pw.SizedBox(height: 4),

        // Patient row
        pw.Row(
          children: [
            pw.Expanded(
              child: pw.Text('${labels.patient}: ${patient.fullName}',
                  style: labelStyle),
            ),
            pw.Text('${labels.refNo}: ${patient.displayId}',
                style: labelStyle),
          ],
        ),
        if (patient.dateOfBirth != null)
          pw.Text(
              '${labels.dob}: ${formatDate(patient.dateOfBirth)}  '
              '${labels.age}: ${ageFromDob(patient.dateOfBirth!)} ${labels.yrs}',
              style: smallStyle),

        pw.SizedBox(height: 8),
        pw.Divider(),
        pw.SizedBox(height: 8),

        // Rp symbol
        pw.Text('Rp',
            style: pw.TextStyle(
                fontSize: 16, fontStyle: pw.FontStyle.italic)),
        pw.SizedBox(height: 8),

        // Medication items
        ...items.asMap().entries.map((e) {
          final i = e.key + 1;
          final item = e.value;
          final nameLine = item.brand.isNotEmpty
              ? '${item.genericName} (${item.brand}) ${item.dose}'
              : '${item.genericName} ${item.dose}';
          final detailLine = [
            item.frequency,
            '${item.durationDays} ${labels.days}',
            if (item.quantity.isNotEmpty) item.quantity,
          ].join(' · ');

          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('$i. $nameLine',
                  style: base(10, weight: pw.FontWeight.bold)),
              pw.Padding(
                padding: const pw.EdgeInsets.only(left: 16, bottom: 6),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(detailLine, style: bodyStyle),
                    if (item.instructions.isNotEmpty)
                      pw.Text(item.instructions, style: smallStyle),
                  ],
                ),
              ),
            ],
          );
        }),

        if (notes.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          pw.Text(notes, style: bodyStyle),
        ],

        pw.Spacer(),
        pw.Divider(),
        pw.SizedBox(height: 32),

        // Signature line
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.end,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.Container(width: 120, height: 0.5, color: PdfColors.black),
                pw.SizedBox(height: 2),
                pw.Text(labels.signature, style: smallStyle),
              ],
            ),
          ],
        ),

        if (doctor.prescriptionFooter.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          pw.Text(doctor.prescriptionFooter,
              style: smallStyle, textAlign: pw.TextAlign.center),
        ],
      ],
    );
  }
}
