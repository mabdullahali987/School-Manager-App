
class AuthState{

  final bool isLoading;
  final bool isLoggedIn;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isLoggedIn = false,
    this.error,
  });

  
  AuthState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    String? error
  }){
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn?? this.isLoading,
      error:error?? this.error,
    );
  }
}