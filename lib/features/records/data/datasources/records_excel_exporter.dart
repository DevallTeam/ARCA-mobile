import 'dart:io';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';

/// Genera el Excel del registrador a partir de sus datos locales (funciona sin internet).
class RecordsExcelExporter {
  const RecordsExcelExporter();

  static const _recordHeaders = [
    'Fecha',
    'Evento',
    'Lugar de registro',
    'Sitio',
    'Cantón',
    'Parroquia',
    'Comunidad',
    'Código hogar',
    'Jefe/a de hogar',
    'Documento',
    'N.º documento',
    'Personas',
    'Clasificación',
    'Vivienda',
    'Duerme en',
    'Bienes perdidos',
    'Medio de vida',
    'Afectación',
    'Necesidades',
    'Recibió ayuda',
    'Organización',
    'Ayuda entregada',
    'Detalle de la ayuda',
    'Latitud',
    'Longitud',
    'Precisión GPS (m)',
    'Ubicación ajustada a mano',
    'GPS original: latitud',
    'GPS original: longitud',
    'Entrega en el mismo lugar',
    'Entrega: latitud',
    'Entrega: longitud',
    'Entrega: referencia',
    'ID registro',
  ];
  static const _personHeaders = [
    'Código hogar',
    'Rol',
    'Nombres y apellidos',
    'Documento',
    'N.º documento',
    'Edad',
    'Sexo',
    'Condiciones',
    'Situación',
    'Celular',
  ];

  Future<String> export(List<AidRecord> records) async {
    final fmt = DateFormat('yyyy-MM-dd HH:mm');
    final book = Excel.createExcel();
    final sheet = book['Registros'];
    final people = book['Personas'];
    book.delete('Sheet1');
    final head = CellStyle(
      bold: true,
      fontColorHex: ExcelColor.white,
      backgroundColorHex: ExcelColor.fromHexString('#0F4C5C'),
    );
    _header(sheet, _recordHeaders, head);
    _header(people, _personHeaders, head);

    for (final r in records) {
      sheet.appendRow([
        TextCellValue(fmt.format(r.createdAt)),
        TextCellValue(labelOf(eventoOptions, r.context.evento)),
        TextCellValue(labelOf(puntoOptions, r.context.punto)),
        TextCellValue(r.context.sitio ?? ''),
        TextCellValue(labelOf(cantonOptions, r.context.canton)),
        TextCellValue(labelOf(parroquiaOptions, r.context.parroquia)),
        TextCellValue(r.context.comunidad),
        TextCellValue(r.idHogar),
        TextCellValue(r.head.nombres),
        TextCellValue(labelOf(docOptions, r.head.docTipo)),
        TextCellValue(r.head.docNum),
        IntCellValue(r.nPersonas),
        TextCellValue(clasificacionLabels[r.clasif] ?? r.clasif),
        TextCellValue(labelOf(danoVivOptions, r.vivienda.danoViv)),
        TextCellValue(labelOf(ubicOptions, r.vivienda.ubic)),
        TextCellValue(labelsOf(bienesOptions, r.vivienda.bienes)),
        TextCellValue(labelOf(medioOptions, r.medioVida.medio)),
        TextCellValue(labelOf(afMvOptions, r.medioVida.afMv)),
        TextCellValue(labelsOf(necOptions, r.nec)),
        TextCellValue(r.ayuda.recibio ? 'Sí' : 'No'),
        TextCellValue(r.ayuda.organizacion),
        TextCellValue(
          r.ayuda.recibio ? labelsOf(ayudaOptions, r.ayuda.tipos) : '',
        ),
        TextCellValue(r.ayuda.detalle ?? ''),
        DoubleCellValue(r.lat),
        DoubleCellValue(r.lng),
        r.gps.accuracy == null
            ? TextCellValue('')
            : DoubleCellValue(r.gps.accuracy!),
        TextCellValue(r.ubicacionAjustada == null ? 'No' : 'Sí'),
        if (r.ubicacionAjustada == null) ...[
          TextCellValue(''),
          TextCellValue(''),
        ] else ...[
          DoubleCellValue(r.gps.lat),
          DoubleCellValue(r.gps.lng),
        ],
        ..._entregaCells(r.entrega),
        TextCellValue(r.id),
      ]);
      for (final (i, p) in r.people.indexed) {
        people.appendRow([
          TextCellValue(r.idHogar),
          TextCellValue(i == 0 ? 'Jefe/a' : 'Miembro'),
          TextCellValue(p.nombres),
          TextCellValue(labelOf(docOptions, p.docTipo)),
          TextCellValue(p.docNum),
          IntCellValue(p.edad),
          TextCellValue(labelOf(sexoOptions, p.sexo)),
          TextCellValue(labelsOf(condOptions, p.cond)),
          TextCellValue(labelOf(estadoOptions, p.estado)),
          TextCellValue(p.celular ?? ''),
        ]);
      }
    }

    final bytes = book.save();
    if (bytes == null) {
      throw const FileSystemException('No se pudo generar el Excel');
    }
    final dir = await getTemporaryDirectory();
    final stamp = DateFormat('yyyyMMdd-HHmm').format(DateTime.now());
    final file = File('${dir.path}/mis-registros-$stamp.xlsx');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  void _header(Sheet sheet, List<String> titles, CellStyle style) {
    sheet.appendRow([for (final t in titles) TextCellValue(t)]);
    for (var c = 0; c < titles.length; c++) {
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 0))
              .cellStyle =
          style;
      sheet.setColumnWidth(c, 22);
    }
  }
}

List<CellValue> _entregaCells(DeliveryPlace? e) => [
  TextCellValue(e == null ? '' : (e.misma ? 'Sí' : 'No')),
  if (e != null && !e.misma && e.lat != null)
    DoubleCellValue(e.lat!)
  else
    TextCellValue(''),
  if (e != null && !e.misma && e.lng != null)
    DoubleCellValue(e.lng!)
  else
    TextCellValue(''),
  TextCellValue(e?.referencia ?? ''),
];
