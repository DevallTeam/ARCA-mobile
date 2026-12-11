import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:register_help_app/core/network/api_endpoints.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_filters.dart';

/// Llamadas HTTP del panel. Todo es de solo lectura.
class AdminRemoteDataSource {
  const AdminRemoteDataSource(this._dio);
  final Dio _dio;

  Future<({String token, String email})> login(
    String email,
    String password,
  ) async {
    final res = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {'email': email.trim().toLowerCase(), 'password': password},
    );
    final data = res.data!;
    return (
      token: data['accessToken'] as String,
      email: (data['user'] as Map<String, dynamic>)['email'] as String,
    );
  }

  Future<Map<String, dynamic>> stats(AdminFilters f) async =>
      (await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.adminStats,
        queryParameters: f.toQuery(),
      )).data!;

  Future<Map<String, dynamic>> records(
    AdminFilters f,
    int page,
    int pageSize,
  ) async => (await _dio.get<Map<String, dynamic>>(
    ApiEndpoints.adminRecords,
    queryParameters: {...f.toQuery(), 'page': page, 'pageSize': pageSize},
  )).data!;

  Future<Map<String, dynamic>> record(String id) async =>
      (await _dio.get<Map<String, dynamic>>(ApiEndpoints.adminRecord(id)))
          .data!;

  /// `soloAyuda`: solo quienes recibieron ayuda mas de una vez (si no, todo registro repetido).
  Future<Map<String, dynamic>> duplicates(
    AdminFilters f,
    int page,
    int pageSize, {
    bool soloAyuda = false,
  }) async => (await _dio.get<Map<String, dynamic>>(
    ApiEndpoints.adminDuplicates,
    queryParameters: {
      ...f.toQuery(),
      'page': page,
      'pageSize': pageSize,
      'tipo': soloAyuda ? 'ayuda' : 'registro',
    },
  )).data!;

  Future<List<Map<String, dynamic>>> history(String tipo, String num) async =>
      ((await _dio.get<List<dynamic>>(
        ApiEndpoints.adminDuplicate(tipo, num),
      )).data!).cast<Map<String, dynamic>>();

  /// Descarga el Excel y lo guarda en un archivo temporal.
  Future<String> exportExcel(AdminFilters f) async {
    final res = await _dio.get<List<int>>(
      ApiEndpoints.adminExport,
      queryParameters: f.toQuery(),
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(minutes: 2),
      ),
    );
    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().toIso8601String().substring(0, 10);
    final file = File('${dir.path}/registro-ayudas-$stamp.xlsx');
    await file.writeAsBytes(res.data!, flush: true);
    return file.path;
  }
}
