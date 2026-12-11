import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/household_rules.dart';
import 'package:register_help_app/features/records/presentation/forms/person_form_state.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/age_input.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/doc_number.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/forms/phone_input.dart';
import 'package:register_help_app/shared/forms/required_text.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

/// Campos de una persona; sirve para el jefe/a de hogar y para cada miembro.
class PersonFields extends StatelessWidget {
  const PersonFields({
    super.key,
    required this.value,
    required this.onChanged,
    required this.isHead,
    this.docUses = 0,
    this.repeatedInHome = false,
  });

  final PersonFormState value;
  final ValueChanged<PersonFormState> onChanged;
  final bool isHead;

  /// Veces que este documento ya aparece en registros de este telefono.
  final int docUses;
  final bool repeatedInHome;

  @override
  Widget build(BuildContext context) {
    final hasDoc = value.docTipo.value != 'sin_doc';
    final doc = value.docNum.value.trim();
    final checkWarning =
        value.docTipo.value == 'cedula' &&
        doc.length == 10 &&
        !isValidCedula(doc);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChoice(
          label: 'Documento',
          required: true,
          options: docOptions,
          value: value.docTipo.value,
          onChanged: (v) => onChanged(value.withDocTipo(v)),
        ),
        if (hasDoc) ...[
          const SizedBox(height: 16),
          AppTextField(
            key: ValueKey('doc-${value.docTipo.value}'),
            label: value.docTipo.value == 'cedula'
                ? 'Número de cédula'
                : 'Número de documento',
            initialValue: value.docNum.value,
            errorText: repeatedInHome
                ? 'Este documento ya está en el hogar'
                : value.docNum.errorText,
            keyboardType: value.docTipo.value == 'cedula'
                ? TextInputType.number
                : TextInputType.text,
            inputFormatters: value.docTipo.value == 'cedula'
                ? [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ]
                : [LengthLimitingTextInputFormatter(20)],
            prefixIcon: Icons.badge_outlined,
            onChanged: (v) => onChanged(
              value.copyWith(docNum: DocNumber.dirty(v, value.docTipo.value)),
            ),
          ),
          if (checkWarning) ...[
            const SizedBox(height: 10),
            const InlineNote(
              'La cédula no pasa la verificación. Revisa los dígitos; si la persona confirma el número, continúa.',
              color: AppColors.warning,
              icon: Icons.warning_amber_rounded,
            ),
          ],
          if (docUses > 0) ...[
            const SizedBox(height: 10),
            InlineNote(
              docUses == 1
                  ? 'Este documento ya tiene 1 registro de ayuda en este teléfono.'
                  : 'Este documento ya tiene $docUses registros de ayuda en este teléfono.',
              color: AppColors.danger,
              icon: Icons.history_rounded,
            ),
          ],
        ],
        const SizedBox(height: 16),
        AppTextField(
          label: 'Nombres y apellidos',
          initialValue: value.nombres.value,
          errorText: value.nombres.errorText,
          textCapitalization: TextCapitalization.words,
          prefixIcon: Icons.person_outline,
          onChanged: (v) =>
              onChanged(value.copyWith(nombres: RequiredText.dirty(v))),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Edad (años cumplidos; menor de 1 año = 0)',
          initialValue: value.edad.value,
          errorText: value.edad.errorText,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(3),
          ],
          prefixIcon: Icons.cake_outlined,
          onChanged: (v) => onChanged(value.copyWith(edad: AgeInput.dirty(v))),
        ),
        const SizedBox(height: 20),
        SingleChoice(
          label: 'Sexo',
          required: true,
          options: sexoOptions,
          value: value.sexo.value,
          error: value.sexo.errorText,
          onChanged: (v) => onChanged(value.copyWith(sexo: Choice.dirty(v))),
        ),
        const SizedBox(height: 20),
        MultiChoice(
          label: 'Condiciones (marca las que apliquen)',
          options: condOptions,
          values: value.cond.value,
          noneValue: 'ninguna',
          onChanged: (v) =>
              onChanged(value.copyWith(cond: value.cond.dirtyWith(v))),
        ),
        if (isHead) ...[
          const SizedBox(height: 20),
          AppTextField(
            label: 'Celular de contacto (opcional)',
            initialValue: value.celular.value,
            errorText: value.celular.errorText,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            prefixIcon: Icons.phone_outlined,
            onChanged: (v) =>
                onChanged(value.copyWith(celular: PhoneInput.dirty(v))),
          ),
        ] else ...[
          const SizedBox(height: 20),
          SingleChoice(
            label: 'Situación por el evento',
            required: true,
            options: estadoOptions,
            value: value.estado,
            onChanged: (v) => onChanged(value.copyWith(estado: v)),
          ),
        ],
      ],
    );
  }
}
