import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

void manageHttpResponse({
  required http.Response response, // HTTP response from request 
  required BuildContext context,   // Context is used to show snackbar 
  required VoidCallback onSuccess, // Callback to execute on successful response 
}) {
  switch (response.statusCode) {
    case 200: // Successful request
      onSuccess();
      break;
    case 201:
      showSnackBar(context, "Resource created successfully");
      break;
    case 400:
      showSnackBar(context, "Bad Request");
      break;
    case 401:
      showSnackBar(context, "Unauthorized");
      break;
    case 403:
      showSnackBar(context, "Forbidden");
      break;
    case 404:
      showSnackBar(context, "Not Found");
      break;
    case 500:
      showSnackBar(context, "Internal Server Error");
      break;
    default:
      showSnackBar(context, "Unknown Error: ${response.statusCode}");
  }
}

// Helper function to show a snackbar
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
