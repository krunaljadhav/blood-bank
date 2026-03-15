import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class DonorCertificatePdf {
  static Future<void> generateCertificate({
    required String name,
    required String age,
    required String bloodGroup,
    required String status,
    required String date,
  }) async {
    final pdf = pw.Document();

    // 1. LOAD ASSETS
    final Uint8List logoBytes =
        (await rootBundle.load('assets/images/raktsetu_logo.png'))
            .buffer
            .asUint8List();

    final Uint8List signatureBytes =
        (await rootBundle.load('assets/images/raktsetu_signature.png'))
            .buffer
            .asUint8List();

    final pw.Font nameFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/GreatVibes-Regular.ttf'),
    );

    final logo = pw.MemoryImage(logoBytes);
    final signature = pw.MemoryImage(signatureBytes);

    // 2. UPDATED CERTIFICATE NUMBER (EmergeCare Prefix)
    final certificateNo = 'EMERGECARE-DONOR-${date.replaceAll('-', '')}';

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (context) {
          return pw.Stack(
            children: [
              // 🎨 BACKGROUND WATERMARK
              pw.Positioned.fill(
                child: pw.Opacity(
                  opacity: 0.05,
                  child: pw.Center(
                    child: pw.Image(logo, width: 320),
                  ),
                ),
              ),

              // 🖼️ MAIN BORDERED CONTAINER
              pw.Container(
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.red800, width: 3),
                ),
                padding: const pw.EdgeInsets.all(24),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    // --- HEADER ---
                    pw.Text(
                      'BLOOD DONATION CERTIFICATE',
                      style: pw.TextStyle(
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.red800,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Text(
                      'Certificate No: $certificateNo',
                      style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                    ),

                    pw.SizedBox(height: 14),
                    pw.Image(logo, height: 100),
                    pw.SizedBox(height: 8),
                    
                    // ✅ UPDATED APP NAME
                    pw.Text(
                      'EMERGECARE',
                      style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),

                    pw.SizedBox(height: 20),
                    pw.Text(
                      'This certificate is proudly presented to',
                      style: pw.TextStyle(fontSize: 12),
                    ),
                    pw.SizedBox(height: 10),

                    // 🌟 DONOR NAME (Script Font & Gold)
                    pw.Text(
                      name,
                      style: pw.TextStyle(
                        font: nameFont,
                        fontSize: 42,
                        color: PdfColors.amber700,
                      ),
                    ),

                    pw.SizedBox(height: 20),

                    // --- APPRECIATION TEXT ---
                    pw.Text(
                      'In sincere appreciation of your selfless act of blood donation.\n'
                      'Your voluntary contribution reflects compassion, responsibility, '
                      'and a deep commitment to humanity.',
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(fontSize: 11, lineSpacing: 1.5),
                    ),

                    pw.SizedBox(height: 15),

                    // --- DETAILS TABLE ---
                    pw.Container(
                      width: 350,
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Table(
                        border: pw.TableBorder.all(color: PdfColors.grey200),
                        children: [
                          _row('Age', age),
                          _row('Blood Group', bloodGroup),
                          _row('Donor Status', status),
                          _row('Date', date),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 20),
                    pw.Text(
                      '“A single drop of blood can make a huge difference.”',
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontStyle: pw.FontStyle.italic,
                      ),
                    ),

                    pw.Spacer(),

                    // --- SIGNATURE AREA ---
                    pw.Align(
                      alignment: pw.Alignment.centerRight,
                      child: pw.Column(
                        children: [
                          pw.Image(signature, width: 140),
                          pw.Container(
                            width: 180,
                            height: 1,
                            color: PdfColors.grey400,
                          ),
                          pw.SizedBox(height: 4),
                          
                          // ✅ UPDATED ISSUING AUTHORITY
                          pw.Text(
                            'Medical Authority, EMERGECARE',
                            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 10),
                    pw.Text(
                      'This is a system-generated certificate and is valid without a physical seal.',
                      style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    // 3. SAVE AND SHARE
    final Uint8List bytes = await pdf.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'EmergeCare_Certificate_${name.replaceAll(' ', '_')}.pdf',
    );
  }

  static pw.TableRow _row(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.all(6),
          child: pw.Text(label, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(6),
          child: pw.Text(value, style: const pw.TextStyle(fontSize: 10)),
        ),
      ],
    );
  }
}