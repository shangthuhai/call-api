import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import '../models/flower_model.dart'; // Import model Flower

class ApiService {
  static final _supabase = Supabase.instance.client;

  // Read
  static Future<List<Flower>> fetchFlowers() async {
    try {
      final response = await _supabase.from('flowers').select();

      final list = (response as List).map((data) => Flower.fromJson(Map<String, dynamic>.from(data))).toList();
      return list;
    } catch (e) {
      debugPrint('LỖI CHI TIẾT SUPABASE: $e');
      throw Exception('Lỗi kết nối CSDL: Vui lòng kiểm tra mạng hoặc bảng Supabase!');
    }
  }

  // Create
  static Future<Flower> createFlower({required String name, required double price, required String imageUrl}) async {
    try {
      final response = await _supabase.from('flowers').insert({
        'name': name,
        'price': price,
        'image_url': imageUrl,
      }).select();

      final data = (response as List).first;
      return Flower.fromJson(Map<String, dynamic>.from(data));
    } catch (e) {
      debugPrint('Create flower error: $e');
      throw Exception('Không thể tạo flower: $e');
    }
  }

  // Update
  static Future<Flower> updateFlower({required int id, required String name, required double price, required String imageUrl}) async {
    try {
      final response = await _supabase.from('flowers').update({
        'name': name,
        'price': price,
        'image_url': imageUrl,
      }).eq('id', id).select();

      final data = (response as List).first;
      return Flower.fromJson(Map<String, dynamic>.from(data));
    } catch (e) {
      debugPrint('Update flower error: $e');
      throw Exception('Không thể cập nhật flower: $e');
    }
  }

  // Delete
  static Future<void> deleteFlower(int id) async {
    try {
      // Use select() to complete the request; some client versions return the response
      await _supabase.from('flowers').delete().eq('id', id).select();
    } catch (e) {
      debugPrint('Delete flower error: $e');
      throw Exception('Không thể xóa flower: $e');
    }
  }
}
