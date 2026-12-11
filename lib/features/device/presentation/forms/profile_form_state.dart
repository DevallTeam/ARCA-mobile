import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

final class ProfileFormState extends Equatable {
  const ProfileFormState({
    this.name = const RequiredText.pure(maxLength: 80),
    this.status = FormzSubmissionStatus.initial,
    this.failure,
  });

  final RequiredText name;
  final FormzSubmissionStatus status;
  final Failure? failure;

  bool get isValid => Formz.validate([name]);
  bool get isSubmitting => status.isInProgress;

  ProfileFormState copyWith({
    RequiredText? name,
    FormzSubmissionStatus? status,
    Failure? failure,
  }) => ProfileFormState(
    name: name ?? this.name,
    status: status ?? this.status,
    failure: failure,
  );

  @override
  List<Object?> get props => [name, status, failure];
}
