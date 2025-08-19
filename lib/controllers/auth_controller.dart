import 'dart:convert';
import 'dart:async';
import 'package:store_app/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:store_app/services/manage_http_response.dart';
import 'package:store_app/views/screens/authentication_screens/login_screen.dart';

class AuthController {
  // IMPORTANT: Replace this with your actual API URL
  static const String baseUri = "http://192.168.1.72:3000"; // ⚠️ UPDATE THIS!
  
  Future<void> signUpUsers({
    required BuildContext context,
    required String fullName,
    required String email,
    required String password,
  }) async {
    // print('🚀 START: signUpUsers called');
    // print('📋 Parameters - Name: $fullName, Email: $email');
    
    try {
      // Test basic connectivity first
      print('🌐 Testing basic connectivity...');
      
      User user = User(
        id: "",
        fullName: fullName,
        email: email,
        state: "",
        city: "",
        locality: "",
        password: password,
        token: null,
      );

      // print('👤 User object created');
      // print('🔄 About to call user.toJson()...');
      
       final userJson = user.toJson();
      // print('📦 user.toJson() result: $userJson');
      // print('📦 user.toJson() type: ${userJson.runtimeType}');
      
       final jsonString = jsonEncode(userJson);
      // print('🔗 jsonEncode result: $jsonString');
      // print('🔗 jsonEncode type: ${jsonString.runtimeType}');

       final url = "$baseUri/api/signup";
      // print('🌐 Full URL: $url');
      // print('🌐 Parsed URI: ${Uri.parse(url)}');

      // print('⏰ About to make HTTP request...');
      
      // Add timeout to prevent hanging
      final response = await http.post(
        Uri.parse(url),
        body: jsonString,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ).timeout(Duration(seconds: 10));

      // print("⏰ HTTP request completed!");
      // print("✅ STATUS CODE: ${response.statusCode}");
      // print("✅ RESPONSE HEADERS: ${response.headers}");
      // print("✅ RESPONSE BODY: ${response.body}");
      // print("✅ RESPONSE BODY LENGTH: ${response.body.length}");

      if (response.statusCode == 200 || response.statusCode == 201) {
       // print('🎉 SUCCESS! Status code indicates success');
        
        if (!context.mounted) {
          //print('⚠️ Context not mounted, cannot show UI');
          return;
        }
        
       // print('📱 About to show success snackbar...');
        showSnackBar(context, 'Account created successfully');
        
        //print('🧭 About to navigate to LoginScreen...');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
        //print('✅ Navigation completed');
      } else {
       // print('❌ FAILURE! Status code: ${response.statusCode}');
        
        String errorMessage = 'Signup failed';
        
        try {
          if (response.body.isNotEmpty) {
            final decoded = jsonDecode(response.body);
            //print('📋 Decoded response: $decoded');
            errorMessage = decoded['message'] ?? 
                          decoded['error'] ?? 
                          decoded['msg'] ?? 
                          'Signup failed with status ${response.statusCode}';
          } else {
            errorMessage = 'Empty response with status ${response.statusCode}';
          }
        } catch (e) {
         // print('❌ Failed to decode error response: $e');
          errorMessage = 'Signup failed: ${response.body}';
        }
        
        //print('⚠️ Final error message: $errorMessage');
        
        if (context.mounted) {
          showSnackBar(context, errorMessage);
        }
      }
    } on TimeoutException catch (e) {
      //print('⏰ TIMEOUT: Request timed out after 10 seconds');
     // print('⏰ This usually means: server not running, wrong URL, or network issues');
      if (context.mounted) {
        showSnackBar(context, 'Request timed out - check server connection');
      }
    } catch (e, stackTrace) {
      // print('❌ EXCEPTION TYPE: ${e.runtimeType}');
      // print('❌ EXCEPTION MESSAGE: $e');
      // print('❌ FULL STACK TRACE:');
      // print(stackTrace);
      
      if (context.mounted) {
        showSnackBar(context, 'Network error: ${e.toString()}');
      }
    }
    
    print('🏁 END: signUpUsers function completed');
  }

  Future<void> signInUsers({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      // print('🔄 Sending signin request...');
      // print('🌐 URL: $baseUri/api/signin');
      // print('📧 Email: $email');

      final response = await http.post(
        Uri.parse("$baseUri/api/signin"),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      // print("✅ SIGNIN STATUS: ${response.statusCode}");
      // print("✅ SIGNIN BODY: ${response.body}");

      manageHttpResponse(
        response: response,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'Login successful');
        },
      );
    } catch (e, stackTrace) {
      // print('❌ Signin Exception: $e');
      // print('❌ Signin Stack trace: $stackTrace');
      
      if (context.mounted) {
        showSnackBar(context, 'Login error: ${e.toString()}');
      }
    }
  }
}

// Helper function - make sure this exists in your project
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      duration: Duration(seconds: 3),
    ),
  );
}