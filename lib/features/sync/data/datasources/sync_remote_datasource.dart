import 'package:dio/dio.dart';
import 'package:register_help_app/core/network/api_endpoints.dart';

enum UploadStatus { created, duplicate, rejected }

class UploadResult {
  const UploadResult(this.id, this.status, this.errors);
  final String? id;
  final UploadStatus status;
  final List<String> errors;
}

class SyncRemoteDataSource {
  const SyncRemoteDataSource(this._dio);
  final Dio _dio;

  Future<void> ping() async {
    await _dio.get<Object?>(
      ApiEndpoints.ping,
      options: Options(receiveTimeout: const Duration(seconds: 10)),
    );
  }

  Future<List<UploadResult>> upload(List<Map<String, dynamic>> records) async {
    final res = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.syncRecords,
      data: {'records': records},
    );
    final results = (res.data?['results'] as List<dynamic>? ?? const []);
    return [
      for (final r in results.cast<Map<String, dynamic>>())
        UploadResult(
          r['id'] as String?,
          switch (r['status']) {
            'created' => UploadStatus.created,
            'duplicate' => UploadStatus.duplicate,
            _ => UploadStatus.rejected,
          },
          [
            for (final e in (r['errors'] as List<dynamic>? ?? const []))
              e.toString(),
          ],
        ),
    ];
  }

  /// 200 con `deleted` o `not_found`: en ambos casos el registro ya no existe en el servidor.
  Future<void> delete(String id) async {
    await _dio.delete<Object?>(ApiEndpoints.syncRecord(id));
  }
}
