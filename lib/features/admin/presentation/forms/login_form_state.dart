import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/shared/forms/email.dart';
import 'package:register_help_app/shared/forms/password.dart';

final class LoginFormState extends Equatable {
  const LoginFormState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.failure,
  });

  final Email email;
  final Password password;
  final FormzSubmissionStatus status;
  final Failure? failure;

  bool get isValid => Formz.validate([email, password]);
  bool get isSubmitting => status.isInProgress;

  LoginFormState copyWith({
    Email? email,
    Password? password,
    FormzSubmissionStatus? status,
    Failure? failure,
  }) => LoginFormState(
    email: email ?? this.email,
    password: password ?? this.password,
    status: status ?? this.status,
    failure: failure,
  );

  @override
  List<Object?> get props => [email, password, status, failure];
}
