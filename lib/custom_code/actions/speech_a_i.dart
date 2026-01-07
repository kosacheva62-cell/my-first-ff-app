// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:typed_data';
import 'dart:html' as html; // Import для работы с Blob и аудиоэлементами

Future<String> speechAI(
  String promptText,
  String apiKey,
  String voice,
) async {
  // Валидация входных данных
  if (apiKey.isEmpty) {
    throw Exception('API key is required.');
  }
  if (promptText.isEmpty) {
    throw Exception('Prompt text is required.');
  }
  try {
    // Установка заголовков запроса
    Map<String, String> headers = {
      'Authorization': 'Bearer $apiKey',
      'Content-Type': 'application/json',
    };
    // Формирование тела запроса
    String body = json.encode({
      'model': 'tts-1',
      'input': promptText,
      'voice': voice,
      'speed': '1',
    });
    // Отправка POST-запроса к API
    final response = await http.post(
      Uri.parse('https://api.proxyapi.ru/openai/v1/audio/speech'),
      headers: headers,
      body: body,
    );
    // Проверка успешности ответа
    if (response.statusCode == 200) {
      // Создание Blob из бинарных данных ответа
      final blob = html.Blob([response.bodyBytes], 'audio/mpeg');
      // Генерация объектного URL для Blob
      final url = html.Url.createObjectUrlFromBlob(blob);
      // Возвращаем созданный URL
      return url;
    } else {
      // Логирование ошибки и выброс исключения с деталями
      print('Failed to generate speech. Status code: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception(
          'Failed to generate speech. Status code: ${response.statusCode}');
    }
  } catch (e) {
    // Логирование исключений и выброс общего исключения
    print('Error in speechAI: $e');
    throw Exception('Failed to process request: $e');
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
