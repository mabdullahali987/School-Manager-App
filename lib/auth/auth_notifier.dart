import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  Future<void> register(String Email, String Password) async {
    state = state.copyWith(isLoggedIn: false, isLoading: true, error: null);

    final url = Uri.parse("http://10.0.2.2:1000/register");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"Email": Email, "Password": Password}),
    );
    final data = jsonDecode(response.body);
    if (data["success"] == true) {
      state = state.copyWith(isLoggedIn: false, isLoading: false, error: null);
    } else {
      state = state.copyWith(
        isLoggedIn: false,
        isLoading: false,
        error: data["message"],
      );
    }

    await Future.delayed(const Duration(seconds: 5));
  }

  Future<void> login(String Email, String Password) async {
    print("LOGIN START");
    state = state.copyWith(isLoggedIn: false, isLoading: true, error: null);

    final url = Uri.parse("http://10.0.2.2:1000/login");

    final response = await http.post(
      url,
      headers: ({"Content-Type": "application/json"}),
      body: jsonEncode({"Email": Email, "Password": Password}),
    );

    final data = jsonDecode(response.body);
    print(data);
    if (data["success"] == true) {
      state = state.copyWith(isLoggedIn: true, error: null);
    } else {
      state = state.copyWith(
        isLoading: false,
        isLoggedIn: false,
        error: data["message"],
      );
    }
  }
}
