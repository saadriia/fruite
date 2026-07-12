import 'package:fruithub/core/services/databaseservice.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServices implements DatabaseService {
  final SupabaseClient client = Supabase.instance.client;

  @override
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {
    final row = documentId == null ? data : {...data, 'id': documentId};
    await client.from(path).insert(row);
  }

  @override
  Future<dynamic> getData({
    required String path,
    String? documentId,
    Map<String, dynamic>? query,
  }) async {
    dynamic request = client.from(path).select();

    if (documentId != null) {
      request = request.eq('id', documentId);
    }

    if (query != null) {
      if (query['orderBy'] != null) {
        request = request.order(
          query['orderBy'],
          ascending: !(query['descending'] as bool? ?? false),
        );
      }
      if (query['limit'] != null) {
        request = request.limit(query['limit'] as int);
      }
    }

    if (documentId != null) {
      return await request.maybeSingle();
    }

    return await request;
  }

  @override
  Future<List<Map<String, dynamic>>> getCollection({
    required String path,
    String? whereField,
    dynamic whereValue,
    String? orderByField,
  }) async {
    dynamic request = client.from(path).select();

    if (whereField != null) {
      request = request.eq(whereField, whereValue);
    }

    if (orderByField != null) {
      request = request.order(orderByField);
    }

    final data = await request;
    return List<Map<String, dynamic>>.from(data);
  }

  @override
  Future<void> setSubDocument({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
    final table = path.split('/').last;
    await client.from(table).upsert({...data, 'id': docId});
  }

  @override
  Future<bool> checkIfDataExists({
    required String path,
    required String docId,
  }) async {
    final data =
        await client.from(path).select('id').eq('id', docId).maybeSingle();
    return data != null;
  }
}
