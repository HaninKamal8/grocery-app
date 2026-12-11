import 'package:dio/dio.dart';

class SupportService {

  final Dio dio = Dio();

  Future<String> sendMessage(
      String message,
      String sessionId,
      ) async {

    final response = await dio.post(

      "YOUR_N8N_WEBHOOK",

      data: {

        "message": message,

        "session_id": sessionId,

      },

    );

    return response.data["reply"];

  }

}