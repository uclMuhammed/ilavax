import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';
part 'auth_state.g.dart';

class UserConverter implements JsonConverter<User?, Map<String, dynamic>?> {
  const UserConverter();

  @override
  User? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return FirebaseAuth.instance.currentUser;
  }

  @override
  Map<String, dynamic>? toJson(User? user) {
    if (user == null) return null;
    return {
      'uid': user.uid,
      'email': user.email,
      'displayName': user.displayName,
      'photoURL': user.photoURL,
      'emailVerified': user.emailVerified,
      'phoneNumber': user.phoneNumber,
    };
  }
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.signIn({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _SignIn;

  const factory AuthState.signUp({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _SignUp;

  const factory AuthState.signOut({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _SignOut;

  const factory AuthState.reload({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _Reload;

  const factory AuthState.verify({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _Verify;

  const factory AuthState.reset({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _Reset;

  const factory AuthState.initial({
    @Default(false) bool isLoading,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FirebaseAuthException? error,
    @UserConverter() User? user,
    @Default(false) bool isSuccess,
  }) = _Initial;

  factory AuthState.fromJson(Map<String, dynamic> json) =>
      _$AuthStateFromJson(json);
}

// Extension Methods
extension AuthStateX on AuthState {
  bool get isAuthenticated => user != null;
  bool get isNotAuthenticated => user == null;
  bool get isEmailNotVerified => user != null && !user!.emailVerified;

  String? get userId => user?.uid;
  String? get userEmail => user?.email;
  String? get userName => user?.displayName;
  String? get userPhoto => user?.photoURL;
  bool get isPhoneVerified => user?.phoneNumber != null;

  bool get hasError => error != null;
  String? get errorMessage => error?.message;
  String? get errorCode => error?.code;
}
