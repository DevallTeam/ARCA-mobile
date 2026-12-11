// Reglas puras del formulario (espejo de backend `src/common/household.ts`).

/// Verifica el digito de la cedula ecuatoriana (misma formula del XLSForm).
bool isValidCedula(String num) {
  if (!RegExp(r'^[0-9]{10}$').hasMatch(num)) return false;
  final d = num.split('').map(int.parse).toList();
  var sum = 0;
  for (var i = 0; i < 9; i++) {
    if (i.isEven) {
      final x = d[i] * 2;
      sum += x > 9 ? x - 9 : x;
    } else {
      sum += d[i];
    }
  }
  return (10 - (sum % 10)) % 10 == d[9];
}

String ageGroup(int age) {
  if (age < 5) return '00-04';
  if (age < 12) return '05-11';
  if (age < 18) return '12-17';
  if (age < 30) return '18-29';
  if (age < 65) return '30-64';
  return '65+';
}

String classify(String danoViv, String afMv, List<String> bienes) {
  if (danoViv == 'no_hab_temp' || danoViv == 'total' || afMv == 'total') {
    return 'damnificado';
  }
  final lost = bienes.isNotEmpty && !bienes.contains('ninguno');
  if (danoViv == 'parcial' || afMv == 'parcial' || lost) return 'afectado';
  return 'sin_afectacion';
}

String householdId(String headDocNum, String recordId) =>
    headDocNum.isNotEmpty ? headDocNum : 'SD-${recordId.substring(0, 8)}';
