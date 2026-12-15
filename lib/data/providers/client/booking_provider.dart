import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sukientotapp/domain/api_url.dart';
import 'package:sukientotapp/core/utils/logger.dart';

class BookingProvider {
  final Dio _dio;

  BookingProvider({required Dio dio}) : _dio = dio;

  Future<List<Map<String, dynamic>>> getEventTypes() async {
    try {
      final response = await _dio.get(AppUrl.quickBookingEventList);
      if (response.data is List) {
        return (response.data as List)
            .map((item) => item as Map<String, dynamic>)
            .toList();
      }
      return [];
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'fetch_failed');
      }
      throw Exception('network_error');
    }
  }

  Future<List<Map<String, dynamic>>> getCategoryAccessories(
    int categoryId,
  ) async {
    try {
      final response = await _dio.get(
        AppUrl.partnerCategoryAccessories(categoryId),
      );
      final dynamic data = response.data is Map<String, dynamic>
          ? response.data['data']
          : response.data;
      if (data is! List) return <Map<String, dynamic>>[];
      return data
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList(growable: false);
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'fetch_failed');
      }
      throw Exception('network_error');
    }
  }

  /// Whether the server may have created the order although the call failed.
  bool _mayHaveBeenSaved(DioException error) => switch (error.type) {
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError ||
    DioExceptionType.unknown => true,
    DioExceptionType.badResponse => (error.response?.statusCode ?? 0) >= 500,
    _ => false,
  };

  Future<Map<String, dynamic>> saveBookingInfo(
    Map<String, dynamic> payload, {
    List<XFile> bookingPhotos = const [],
  }) async {
    try {
      final Object requestData;

      if (bookingPhotos.isNotEmpty) {
        // Build multipart fields explicitly. FormData.fromMap can encode
        // collection values differently depending on Dio's list format;
        // Laravel expects accessory_ids[] entries for multipart arrays.
        final formData = FormData();
        for (final MapEntry<String, dynamic> entry in payload.entries) {
          if (entry.key == 'accessory_ids' && entry.value is List) {
            for (final dynamic accessoryId
                in entry.value as List<dynamic>) {
              formData.fields.add(
                MapEntry('accessory_ids[]', accessoryId.toString()),
              );
            }
            continue;
          }

          final String fieldValue = entry.key == 'requires_invoice'
              ? (entry.value == true || entry.value == 1 ? '1' : '0')
              : entry.value?.toString() ?? '';
          formData.fields.add(MapEntry(entry.key, fieldValue));
        }
        for (final photo in bookingPhotos) {
          formData.files.add(
            MapEntry(
              'booking_photos[]',
              await MultipartFile.fromFile(photo.path, filename: photo.name),
            ),
          );
        }

        requestData = formData;
      } else {
        requestData = payload;
      }

      if (requestData is FormData) {
        logger.d('Request fields: ${requestData.fields}');
        logger.d(
          'Request files: ${requestData.files.map((entry) => '${entry.key}: ${entry.value.filename}').toList()}',
        );
      } else {
        logger.d('Request Data: $requestData');
      }

      final response = await _dio.post(
        AppUrl.quickBookingSave,
        data: requestData,
        options: Options(
          contentType: requestData is FormData ? 'multipart/form-data' : null,
          // Saving can outlast the default timeout, especially with photos.
          receiveTimeout: const Duration(seconds: 60),
        ),
      );
      final dynamic body = response.data;
      if (body is! Map<String, dynamic>) {
        return {'success': false, 'may_have_been_saved': true};
      }
      return {'success': true, ...body};
    } on DioException catch (e) {
      // A gateway error page is a String, not the usual JSON object.
      final dynamic data = e.response?.data;
      final Map<dynamic, dynamic>? body = data is Map ? data : null;
      if (e.response?.statusCode == 422) {
        return {
          'success': false,
          'message': body?['message'] ?? 'booking_failed',
          'errors': body?['errors'] ?? {},
        };
      }
      return {
        'success': false,
        'message': body?['message'] ?? 'network_error',
        'may_have_been_saved': _mayHaveBeenSaved(e),
      };
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
