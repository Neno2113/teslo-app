import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:teslo_shop/features/auth/presentation/providers/auth_provider.dart';
import 'package:teslo_shop/features/shared/infrastructure/inputs/inputs.dart';



final registerFormProvider = StateNotifierProvider<RegisterFormNotifier, RegisterFormState>((ref) {
  
  final registerUserCallback = ref.watch( authProvider.notifier ).registerUser;

  return RegisterFormNotifier(
    registerUserCallback: registerUserCallback
  );
});



class RegisterFormNotifier extends StateNotifier<RegisterFormState> {
  
  Function(String, String, String) registerUserCallback;
  
  RegisterFormNotifier({
    required this.registerUserCallback
  }): super( RegisterFormState() );
  

  onFullNameChange( String value ){
    final newFullName = FullName.dirty(value);
    state = state.copyWith(
      fullName: newFullName,
      isValid: Formz.validate([ 
        newFullName, 
        state.email, 
        state.password,
        state.repeatPassword,
      ])
    );
  }


  onEmailChange( String value ){
    final newEmail = Email.dirty(value);
    state = state.copyWith(
      email: newEmail,
      isValid: Formz.validate([ 
        newEmail, 
        state.fullName, 
        state.password,
        state.repeatPassword,
      ])
    );
  }

  onPasswordChange( String value ){
    final newPassword = Password.dirty(value);
    state = state.copyWith(
      password: newPassword,
      isValid: Formz.validate([ 
        newPassword, 
        state.fullName, 
        state.email,
        state.repeatPassword,
      ])
    );
  }

  onRepeatPasswordChange( String value ){
    final newRepeatPassword = RepeatPassword.dirty(value: value, password: state.password.value);
    state = state.copyWith(
      repeatPassword: newRepeatPassword,
      isValid: Formz.validate([ 
        newRepeatPassword, 
        state.fullName, 
        state.email,
        state.password,
      ])
    );
  }


  onFormSubmit() async {
    _touchEveryField();

    if( !state.isValid ) return;

    registerUserCallback(
      state.fullName.value, 
      state.email.value, 
      state.password.value, 
    );
  }

  _touchEveryField(){
    final fullName = FullName.dirty(state.fullName.value);
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);
    final confirmPassword = RepeatPassword.dirty(password: state.password.value, value: state.repeatPassword.value);
  

    state = state.copyWith(
      isFormPosted: true,
      email: email,
      password: password,
      fullName: fullName,
      repeatPassword: confirmPassword,
      isValid: Formz.validate([
        email,
        password,
        fullName,
        confirmPassword
        // confirmPassword
        // confirmPassword

      ])
    );
  }
}


class RegisterFormState {

  final bool isPosting;
  final bool isFormPosted;
  final bool isValid;
  final FullName fullName;
  final Email email;
  final Password password;
  final RepeatPassword repeatPassword;

  RegisterFormState({
    this.isPosting = false, 
    this.isFormPosted = false, 
    this.isValid = false, 
    this.fullName = const FullName.pure(), 
    this.email = const Email.pure(), 
    this.password = const Password.pure(), 
    this.repeatPassword = const RepeatPassword.pure()
  });


  RegisterFormState copyWith({
    bool? isPosting,
    bool? isFormPosted,
    bool? isValid,
    FullName? fullName,
    Email? email,
    Password? password,
    RepeatPassword? repeatPassword,
  }) => RegisterFormState(
    isPosting: isPosting ?? this.isPosting,
    isFormPosted: isFormPosted ?? this.isFormPosted,
    isValid: isValid ?? this.isValid,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    password: password ?? this.password,
    repeatPassword: repeatPassword ?? this.repeatPassword,
  );


  @override
  String toString() { 
    return '''
      RegisterFormState:
        isPosting: $isPosting
        isFormPosted: $isFormPosted
        isValid: $isValid
        fullName: $fullName
        email: $email
        password: $password
        repeatPassword: $repeatPassword
    ''';
  }


}