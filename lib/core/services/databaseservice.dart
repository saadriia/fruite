

abstract class DatabaseService {
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  });

  Future<dynamic> getData({
    required String path,
    String? documentId,
    Map<String, dynamic>? query,
  });

  Future<List<Map<String, dynamic>>> getCollection({
    required String path,
    String? whereField,
    dynamic whereValue,
    String? orderByField,
  });

  Future<void> setSubDocument({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
    bool merge = false,
  });

  Future<bool> checkIfDataExists({
    required String path,
    required String docId,
  }) async {
    // Implement the logic to check if the document exists in the database
    // Return true if it exists, false otherwise
    return false; // Placeholder implementation
  }
}
