import 'package:dio/dio.dart';
import 'package:hermes_api/hermes_api.dart';

Future<void> main() async {
  final hermes = HermesApi(
    dio: Dio(BaseOptions(baseUrl: 'http://localhost:8765')),
  );
  final api = hermes.getDefaultApi();
  final response = await api
      .achievementsApiPluginsHermesAchievementsAchievementsGet();
  print(response.data);
}
