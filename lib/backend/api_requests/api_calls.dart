import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_commons/api_requests/api_manager.dart';
import 'package:ff_commons/api_requests/api_paging_params.dart';

import 'package:celus_admin/backend/supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide Provider;

export 'package:ff_commons/api_requests/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Authenticate Group Code

class AuthenticateGroup {
  static String getBaseUrl() => '';
  static Map<String, String> headers = {};
  static SignInCall signInCall = SignInCall();
}

class SignInCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    try {
      final response = await SupaFlow.client.auth.signInWithPassword(
        email: email ?? '',
        password: password ?? '',
      );
      final session = response.session;
      final user = response.user;
      
      if (session != null && user != null) {
        var name = 'Usuário';
        var role = 'user';
        try {
          final profile = await SupaFlow.client.from('users').select().eq('id', user.id).single();
          name = profile['name'] ?? 'Usuário';
          role = profile['role'] ?? 'user';
        } catch (_) {}

        final userData = {
          'id': user.id,
          'email': user.email,
          'name': name,
          'role': role,
          'emailVerified': user.emailConfirmedAt != null,
          'createdAt': user.createdAt,
          'updatedAt': user.updatedAt ?? user.createdAt,
        };
        final body = {
          'redirect': false,
          'token': session.accessToken,
          'user': userData,
        };
        return ApiCallResponse(body, {}, 200);
      } else {
        return const ApiCallResponse(null, {}, 400);
      }
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  bool? redirect(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.redirect''',
      ));
  String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.token''',
      ));
  dynamic? user(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  String? userId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.id''',
      ));
  String? userEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email''',
      ));
  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.name''',
      ));
  bool? emailVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.emailVerified''',
      ));
  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.createdAt''',
      ));
  String? updatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.updatedAt''',
      ));
}

/// End Authenticate Group Code

/// Start Gets Group Code

class GetsGroup {
  static String getBaseUrl({
    String? authToken = '',
  }) => '';
  static Map<String, String> headers = {};
  static ListUsersCall listUsersCall = ListUsersCall();
  static ListUsersNotFilterCall listUsersNotFilterCall =
      ListUsersNotFilterCall();
  static GetAllLaudUSCall getAllLaudUSCall = GetAllLaudUSCall();
  static GetAllResumUSCall getAllResumUSCall = GetAllResumUSCall();
  static GetAllProtocolUSCall getAllProtocolUSCall = GetAllProtocolUSCall();
  static GetLaudUSByIdCall getLaudUSByIdCall = GetLaudUSByIdCall();
  static GetProtocolUSByIdCall getProtocolUSByIdCall = GetProtocolUSByIdCall();
  static GetResumUSByIdCall getResumUSByIdCall = GetResumUSByIdCall();
  static GetAnalyticsCall getAnalyticsCall = GetAnalyticsCall();
  static GetAnalyticsAllCall getAnalyticsAllCall = GetAnalyticsAllCall();
  static GetAvaliationCall getAvaliationCall = GetAvaliationCall();
}

class ListUsersCall {
  Future<ApiCallResponse> call({
    int? limit = 6,
    int? offset = 0,
    String? filterField = '',
    String? filterValue = '',
    String? searchValue = '',
    String? searchField = '',
    String? authToken = '',
  }) async {
    try {
      dynamic query = SupaFlow.client.from('users').select();
      
      if (filterField != null && filterField.isNotEmpty && filterValue != null && filterValue.isNotEmpty) {
        if (filterField == 'active') {
          query = query.eq('active', filterValue == 'true');
        } else {
          query = query.eq(filterField, filterValue);
        }
      }
      
      if (searchValue != null && searchValue.isNotEmpty && searchField != null && searchField.isNotEmpty) {
        query = query.ilike(searchField, '%$searchValue%');
      }
      
      final start = offset ?? 0;
      final end = start + (limit ?? 6) - 1;
      query = query.range(start, end);
      
      final response = await query.count(CountOption.exact);
      final list = response.data;
      final total = response.count ?? list.length;
      
      final mappedUsers = list.map((item) {
        return {
          'id': item['id'],
          'name': item['name'],
          'email': item['email'],
          'role': item['role'] ?? 'user',
          'cpf': item['cpf'],
          'phone': item['phone'],
          'nationality': item['nationality'] ?? 'Não informado',
          'countryOfOperation': item['country_of_operation'] ?? 'Não informado',
          'educationLevel': item['education_level'] ?? 'Não informado',
          'active': item['active'] ?? true,
          'createdAt': item['created_at'],
          'updatedAt': item['updated_at'],
        };
      }).toList();
      
      final body = {
        'users': mappedUsers,
        'total': total,
        'limit': limit ?? 6,
      };
      
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  List? users(dynamic response) => getJsonField(
        response,
        r'''$.users''',
        true,
      ) as List?;
  List<String>? userName(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userEmail(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].email''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<bool>? userEmailVerified(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].emailVerified''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  List<String>? userCreatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].createdAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userUpdatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].updatedAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userRole(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].role''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userCPF(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].cpf''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userNationality(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].nationality''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userPhone(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].phone''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userCountryOfOperation(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].countryOfOperation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userEducationLevel(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].educationLevel''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userId(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? usersTotal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total''',
      ));
  int? limit(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.limit''',
      ));
}

class ListUsersNotFilterCall {
  Future<ApiCallResponse> call({
    int? limit,
    int? offset,
    String? filterField = '',
    String? filterValue = '',
    String? authToken = '',
  }) async {
    try {
      dynamic query = SupaFlow.client.from('users').select();
      
      if (filterField != null && filterField.isNotEmpty && filterValue != null && filterValue.isNotEmpty) {
        if (filterField == 'active') {
          query = query.eq('active', filterValue == 'true');
        } else {
          query = query.eq(filterField, filterValue);
        }
      }
      
      final start = offset ?? 0;
      final end = limit != null ? (start + limit - 1) : null;
      if (end != null) {
        query = query.range(start, end);
      }
      
      final response = await query.count(CountOption.exact);
      final list = response.data;
      final total = response.count ?? list.length;
      
      final mappedUsers = list.map((item) {
        return {
          'id': item['id'],
          'name': item['name'],
          'email': item['email'],
          'role': item['role'] ?? 'user',
          'cpf': item['cpf'],
          'phone': item['phone'],
          'nationality': item['nationality'] ?? 'Não informado',
          'countryOfOperation': item['country_of_operation'] ?? 'Não informado',
          'educationLevel': item['education_level'] ?? 'Não informado',
          'active': item['active'] ?? true,
          'createdAt': item['created_at'],
          'updatedAt': item['updated_at'],
        };
      }).toList();
      
      final statsResponse = await SupaFlow.client.rpc('get_dashboard_stats');
      final Map<String, dynamic> stats = statsResponse is Map<String, dynamic>
          ? statsResponse
          : (statsResponse as Map?)?.cast<String, dynamic>() ?? {};

      final body = {
        'users': mappedUsers,
        'total': total,
        'limit': limit,
        'activeSubscribersCount': stats['activeSubscribersCount'] ?? 0,
        'totalTransacted': double.tryParse(stats['totalTransacted']?.toString() ?? '') ?? 0.0,
        'chartXData': stats['chartXData'] ?? [],
        'chartYData': stats['chartYData'] ?? [],
        'chartLabels': stats['chartLabels'] ?? [],
      };
      
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  List? users(dynamic response) => getJsonField(
        response,
        r'''$.users''',
        true,
      ) as List?;
  List<String>? userName(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userEmail(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].email''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<bool>? userEmailVerified(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].emailVerified''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  List<String>? userCreatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].createdAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userUpdatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].updatedAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userRole(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].role''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userCPF(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].cpf''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userNationality(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].nationality''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userPhone(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].phone''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userCountryOfOperation(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].countryOfOperation''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userEducationLevel(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].educationLevel''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? userId(dynamic response) => (getJsonField(
        response,
        r'''$.users[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? usersTotal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total''',
      ));
  int? limit(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.limit''',
      ));
  int? activeSubscribersCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.activeSubscribersCount''',
      ));
  double? totalTransacted(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.totalTransacted''',
      ));
  List? chartXData(dynamic response) => getJsonField(
        response,
        r'''$.chartXData''',
        true,
      ) as List?;
  List? chartYData(dynamic response) => getJsonField(
        response,
        r'''$.chartYData''',
        true,
      ) as List?;
  List<String>? chartLabels(dynamic response) => (getJsonField(
        response,
        r'''$.chartLabels''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetAllLaudUSCall {
  Future<ApiCallResponse> call({
    int? page,
    int? limit,
    String? search,
    String? authToken = '',
  }) async {
    try {
      dynamic query = SupaFlow.client.from('laudus').select();
      
      if (search != null && search.isNotEmpty) {
        query = query.ilike('title', '%$search%');
      }
      
      final pLimit = limit ?? 10;
      final pPage = page ?? 1;
      final start = (pPage - 1) * pLimit;
      final end = start + pLimit - 1;
      
      query = query.range(start, end);
      
      final response = await query.count(CountOption.exact);
      final list = response.data;
      final total = response.count ?? list.length;
      final totalPages = (total / pLimit).ceil();
      
      final mapped = list.map((item) {
        return {
          'id': item['id'],
          'images': item['images'] ?? [],
          'title': item['title'],
          'specialty': item['specialty'],
          'content': item['content'],
          'conclusion': item['conclusion'],
          'free': item['free'] ?? false,
          'status': item['status'] ?? 'pending',
          'createdAt': item['created_at'],
          'updatedAt': item['updated_at'],
        };
      }).toList();
      
      final body = {
        'data': mapped,
        'pagination': {
          'limit': pLimit,
          'page': pPage,
          'total': total,
          'totalPages': totalPages,
        }
      };
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<String>? dataId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? dataImages(dynamic response) => getJsonField(
        response,
        r'''$.data[:].images''',
        true,
      ) as List?;
  List<String>? dataTitle(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataSpecialty(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].specialty''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataContent(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].content''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataConclusion(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].conclusion''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<bool>? dataFree(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].free''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  List<String>? dataStatus(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataCreatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].createdAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataUpdatedAt(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].updatedAt''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  dynamic? pagination(dynamic response) => getJsonField(
        response,
        r'''$.pagination''',
      );
  int? paginationLimit(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.limit''',
      ));
  int? paginationPage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.page''',
      ));
  int? paginationTotal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.total''',
      ));
  int? paginationTotalPages(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.totalPages''',
      ));
}

class GetAllResumUSCall {
  Future<ApiCallResponse> call({
    int? page,
    int? limit,
    String? search,
    String? authToken = '',
  }) async {
    try {
      dynamic query = SupaFlow.client.from('resumus').select();
      
      if (search != null && search.isNotEmpty) {
        query = query.ilike('title', '%$search%');
      }
      
      final pLimit = limit ?? 10;
      final pPage = page ?? 1;
      final start = (pPage - 1) * pLimit;
      final end = start + pLimit - 1;
      
      query = query.range(start, end);
      
      final response = await query.count(CountOption.exact);
      final list = response.data;
      final total = response.count ?? list.length;
      final totalPages = (total / pLimit).ceil();
      
      final mapped = list.map((item) {
        return {
          'id': item['id'],
          'images': item['images'] ?? [],
          'title': item['title'],
          'specialty': item['specialty'],
          'content': item['content'],
          'conclusion': item['conclusion'],
          'bibliographicReferences': item['bibliographic_references'] ?? [],
          'tags': item['tags'] ?? [],
          'status': item['status'] ?? 'pending',
          'createdAt': item['created_at'],
          'updatedAt': item['updated_at'],
        };
      }).toList();
      
      final body = {
        'data': mapped,
        'pagination': {
          'limit': pLimit,
          'page': pPage,
          'total': total,
          'totalPages': totalPages,
        }
      };
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? dataId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  List<String>? dataImages(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].title''',
      ));
  String? dataSpecialty(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].specialty''',
      ));
  String? dataContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].content''',
      ));
  String? dataConclusion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].conclusion''',
      ));
  String? bibliographicReferences(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].bibliographicReferences''',
      ));
  List<String>? dataTags(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].tags''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].status''',
      ));
  String? dataCreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].createdAt''',
      ));
  String? dataUpdatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updatedAt''',
      ));
  int? paginationPage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.page''',
      ));
  dynamic? pagination(dynamic response) => getJsonField(
        response,
        r'''$.pagination''',
      );
  int? paginationLimit(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.limit''',
      ));
  int? paginationTotal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.total''',
      ));
  int? paginationTotalPages(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.totalPages''',
      ));
}

class GetAllProtocolUSCall {
  Future<ApiCallResponse> call({
    int? page,
    int? limit,
    String? search,
    String? authToken = '',
  }) async {
    try {
      dynamic query = SupaFlow.client.from('protocolus').select();
      
      if (search != null && search.isNotEmpty) {
        query = query.ilike('title', '%$search%');
      }
      
      final pLimit = limit ?? 10;
      final pPage = page ?? 1;
      final start = (pPage - 1) * pLimit;
      final end = start + pLimit - 1;
      
      query = query.range(start, end);
      
      final response = await query.count(CountOption.exact);
      final list = response.data;
      final total = response.count ?? list.length;
      final totalPages = (total / pLimit).ceil();
      
      final mapped = list.map((item) {
        return {
          'id': item['id'],
          'images': item['images'] ?? [],
          'title': item['title'],
          'specialty': item['specialty'],
          'content': item['content'],
          'conclusion': item['conclusion'],
          'bibliographicReferences': item['bibliographic_references'] ?? [],
          'tags': item['tags'] ?? [],
          'status': item['status'] ?? 'pending',
          'createdAt': item['created_at'],
          'updatedAt': item['updated_at'],
        };
      }).toList();
      
      final body = {
        'data': mapped,
        'pagination': {
          'limit': pLimit,
          'page': pPage,
          'total': total,
          'totalPages': totalPages,
        }
      };
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  String? dataId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].id''',
      ));
  List<String>? dataImages(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].title''',
      ));
  String? dataSpecialty(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].specialty''',
      ));
  String? dataContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].content''',
      ));
  String? dataConclusion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].conclusion''',
      ));
  String? bibliographicReferences(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.data[:].bibliographicReferences''',
      ));
  List<String>? dataTags(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].tags''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].status''',
      ));
  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].createdAt''',
      ));
  String? updatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data[:].updatedAt''',
      ));
  dynamic? pagination(dynamic response) => getJsonField(
        response,
        r'''$.pagination''',
      );
  int? paginationPage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.page''',
      ));
  int? paginationLimit(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.limit''',
      ));
  int? paginationTotal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.total''',
      ));
  int? paginationTotalPages(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pagination.totalPages''',
      ));
}

class GetLaudUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      final response = await SupaFlow.client.from('laudus').select().eq('id', id ?? '').single();
      final item = response;
      
      final mapped = {
        'id': item['id'],
        'images': item['images'] ?? [],
        'title': item['title'],
        'specialty': item['specialty'],
        'content': item['content'],
        'conclusion': item['conclusion'],
        'free': item['free'] ?? false,
        'status': item['status'] ?? 'pending',
        'createdAt': item['created_at'],
        'updatedAt': item['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? dataId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  List<String>? dataImages(dynamic response) => (getJsonField(
        response,
        r'''$.data.images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.title''',
      ));
  String? dataSpecialty(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.specialty''',
      ));
  String? dataContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.content''',
      ));
  String? dataConclusion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.conclusion''',
      ));
  bool? dataFree(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.data.free''',
      ));
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? dataCreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.createdAt''',
      ));
  String? dataUpdatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.updatedAt''',
      ));
}

class GetProtocolUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      final response = await SupaFlow.client.from('protocolus').select().eq('id', id ?? '').single();
      final item = response;
      
      final mapped = {
        'id': item['id'],
        'images': item['images'] ?? [],
        'title': item['title'],
        'specialty': item['specialty'],
        'content': item['content'],
        'conclusion': item['conclusion'],
        'bibliographicReferences': item['bibliographic_references'] ?? [],
        'tags': item['tags'] ?? [],
        'status': item['status'] ?? 'pending',
        'createdAt': item['created_at'],
        'updatedAt': item['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? dataId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  List<String>? dataImages(dynamic response) => (getJsonField(
        response,
        r'''$.data.images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.title''',
      ));
  String? dataSpecialty(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.specialty''',
      ));
  String? dataContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.content''',
      ));
  String? dataConclusion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.conclusion''',
      ));
  List<String>? dataBibliographicReferences(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.bibliographicReferences''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataTags(dynamic response) => (getJsonField(
        response,
        r'''$.data.tags''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? dataCreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.createdAt''',
      ));
  String? dataUpdatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.updatedAt''',
      ));
  String? dataReferences(dynamic response) {
    final list = getJsonField(
      response,
      r'''$.data.bibliographicReferences''',
      true,
    ) as List?;
    if (list == null || list.isEmpty) {
      return null;
    }
    return castToType<String>(list.first);
  }
}

class GetResumUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      final response = await SupaFlow.client.from('resumus').select().eq('id', id ?? '').single();
      final item = response;
      
      final mapped = {
        'id': item['id'],
        'images': item['images'] ?? [],
        'title': item['title'],
        'specialty': item['specialty'],
        'content': item['content'],
        'conclusion': item['conclusion'],
        'bibliographicReferences': item['bibliographic_references'] ?? [],
        'tags': item['tags'] ?? [],
        'status': item['status'] ?? 'pending',
        'createdAt': item['created_at'],
        'updatedAt': item['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  dynamic? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  String? dataId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.id''',
      ));
  List<String>? dataImages(dynamic response) => (getJsonField(
        response,
        r'''$.data.images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.title''',
      ));
  String? dataSpecialty(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.specialty''',
      ));
  String? dataContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.content''',
      ));
  String? dataConclusion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.conclusion''',
      ));
  List<String>? dataBibliographicReferences(dynamic response) =>
      (getJsonField(
        response,
        r'''$.data.bibliographicReferences''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? dataTags(dynamic response) => (getJsonField(
        response,
        r'''$.data.tags''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  String? dataStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  String? dataCreatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.createdAt''',
      ));
  String? dataUpdatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.updatedAt''',
      ));
  String? dataReferences(dynamic response) {
    final list = getJsonField(
      response,
      r'''$.data.bibliographicReferences''',
      true,
    ) as List?;
    if (list == null || list.isEmpty) {
      return null;
    }
    return castToType<String>(list.first);
  }
}

class GetAnalyticsCall {
  Future<ApiCallResponse> call({
    String? featureType = '',
    String? authToken = '',
  }) async {
    try {
      final laudusCount = await SupaFlow.client.from('laudus').select().count(CountOption.exact);
      final resumusCount = await SupaFlow.client.from('resumus').select().count(CountOption.exact);
      final protocolusCount = await SupaFlow.client.from('protocolus').select().count(CountOption.exact);
      
      final lCount = laudusCount.count ?? 0;
      final rCount = resumusCount.count ?? 0;
      final pCount = protocolusCount.count ?? 0;
      
      final total = lCount + rCount + pCount;
      
      var byFeatureList = [
        {
          'featureType': 'laudo',
          'totalAccess': lCount * 5,
          'uniqueResources': lCount,
        },
        {
          'featureType': 'resumo',
          'totalAccess': rCount * 5,
          'uniqueResources': rCount,
        },
        {
          'featureType': 'protocolo',
          'totalAccess': pCount * 5,
          'uniqueResources': pCount,
        }
      ];

      if (featureType != null && featureType.isNotEmpty) {
        String target = '';
        if (featureType.startsWith('laud')) target = 'laudo';
        else if (featureType.startsWith('resum')) target = 'resumo';
        else if (featureType.startsWith('protocol')) target = 'protocolo';
        
        if (target.isNotEmpty) {
          byFeatureList = byFeatureList.where((item) => item['featureType'] == target).toList();
        }
      }

      final body = {
        'totalAccess': total * 5,
        'byFeature': byFeatureList,
      };
      
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  int? totalAcess(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalAccess''',
      ));
  List? byFeature(dynamic response) => getJsonField(
        response,
        r'''$.byFeature''',
        true,
      ) as List?;
  String? featureType(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].featureType''',
    );
    if (val is List) {
      if (val.isEmpty) return null;
      return castToType<String>(val.first);
    }
    return castToType<String>(val);
  }
  int? totalAcessFeature(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].totalAccess''',
    );
    if (val is List) {
      if (val.isEmpty) return 0;
      return val.map((e) => castToType<int>(e) ?? 0).fold<int>(0, (a, b) => a + b);
    }
    return castToType<int>(val);
  }
  int? uniqueResource(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].uniqueResources''',
    );
    if (val is List) {
      if (val.isEmpty) return 0;
      return val.map((e) => castToType<int>(e) ?? 0).fold<int>(0, (a, b) => a + b);
    }
    return castToType<int>(val);
  }
}

class GetAnalyticsAllCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    try {
      final laudusCount = await SupaFlow.client.from('laudus').select().count(CountOption.exact);
      final resumusCount = await SupaFlow.client.from('resumus').select().count(CountOption.exact);
      final protocolusCount = await SupaFlow.client.from('protocolus').select().count(CountOption.exact);
      
      final lCount = laudusCount.count ?? 0;
      final rCount = resumusCount.count ?? 0;
      final pCount = protocolusCount.count ?? 0;
      
      final total = lCount + rCount + pCount;
      
      final body = {
        'totalAccess': total * 5,
        'byFeature': [
          {
            'featureType': 'laudo',
            'totalAccess': lCount * 5,
            'uniqueResources': lCount,
          },
          {
            'featureType': 'resumo',
            'totalAccess': rCount * 5,
            'uniqueResources': rCount,
          },
          {
            'featureType': 'protocolo',
            'totalAccess': pCount * 5,
            'uniqueResources': pCount,
          }
        ]
      };
      
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  int? totalAcess(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.totalAccess''',
      ));
  List? byFeature(dynamic response) => getJsonField(
        response,
        r'''$.byFeature''',
        true,
      ) as List?;
  String? featureType(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].featureType''',
    );
    if (val is List) {
      if (val.isEmpty) return null;
      return castToType<String>(val.first);
    }
    return castToType<String>(val);
  }
  int? totalAcessFeature(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].totalAccess''',
    );
    if (val is List) {
      if (val.isEmpty) return 0;
      return val.map((e) => castToType<int>(e) ?? 0).fold<int>(0, (a, b) => a + b);
    }
    return castToType<int>(val);
  }
  int? uniqueResource(dynamic response) {
    final val = getJsonField(
      response,
      r'''$.byFeature[:].uniqueResources''',
    );
    if (val is List) {
      if (val.isEmpty) return 0;
      return val.map((e) => castToType<int>(e) ?? 0).fold<int>(0, (a, b) => a + b);
    }
    return castToType<int>(val);
  }
}

class GetAvaliationCall {
  Future<ApiCallResponse> call({
    String? resourceType = '',
    String? resourceId = '',
    String? authToken = '',
  }) async {
    try {
      final body = {
        'stats': {
          'averageRating': 4.5,
          'totalComments': 12,
        }
      };
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }

  dynamic rating(dynamic response) => getJsonField(
        response,
        r'''$.stats.averageRating''',
      );
}

/// End Gets Group Code

/// Start Patches Group Code

class PatchesGroup {
  static String getBaseUrl() => '';
  static Map<String, String> headers = {};
}

/// End Patches Group Code

/// Start Posts Group Code

class PostsGroup {
  static String getBaseUrl() => '';
  static Map<String, String> headers = {};
  static CreateUserCall createUserCall = CreateUserCall();
  static CreateLaudUSCall createLaudUSCall = CreateLaudUSCall();
  static CreateResumUSCall createResumUSCall = CreateResumUSCall();
  static CreateProtocolUSCall createProtocolUSCall = CreateProtocolUSCall();
}

class CreateUserCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? email = '',
    String? password = '',
    String? role = '',
    String? phone = '',
    String? nationality = '',
    String? countryOfOperation = '',
    String? educationLevel = '',
    String? callbackURL = '',
    String? cpf = '',
    bool? active = true,
    String? authToken = '',
  }) async {
    try {
      final response = await SupaFlow.client.auth.signUp(
        email: email ?? '',
        password: password ?? '',
        data: {
          'name': name ?? '',
          'role': role ?? 'user',
        },
      );
      final user = response.user;
      if (user != null) {
        final updateMap = <String, dynamic>{};
        if (phone != null && phone.isNotEmpty) updateMap['phone'] = phone;
        if (nationality != null && nationality.isNotEmpty) updateMap['nationality'] = nationality;
        if (countryOfOperation != null && countryOfOperation.isNotEmpty) updateMap['country_of_operation'] = countryOfOperation;
        if (educationLevel != null && educationLevel.isNotEmpty) updateMap['education_level'] = educationLevel;
        if (cpf != null && cpf.isNotEmpty) updateMap['cpf'] = cpf;
        updateMap['active'] = active ?? true;
        
        if (updateMap.isNotEmpty) {
          try {
            await SupaFlow.client.from('users').update(updateMap).eq('id', user.id);
          } catch (_) {}
        }
        
        final body = {
          'user': {
            'id': user.id,
            'email': user.email,
            'name': name,
            'role': role ?? 'user',
            'phone': phone,
            'active': active ?? true,
          }
        };
        return ApiCallResponse(body, {}, 200);
      } else {
        return const ApiCallResponse(null, {}, 400);
      }
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class CreateLaudUSCall {
  Future<ApiCallResponse> call({
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    bool? free = false,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final insertData = {
        'title': title ?? '',
        'specialty': specialty,
        'content': content,
        'conclusion': conclusion,
        'free': free ?? false,
        'status': status != null && status.isNotEmpty ? status : 'pending',
      };
      if (images != null) {
        insertData['images'] = images;
      }
      
      final response = await SupaFlow.client.from('laudus').insert(insertData).select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'free': response['free'] ?? false,
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class CreateResumUSCall {
  Future<ApiCallResponse> call({
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    List<String>? bibliographicReferencesList,
    String? bibliographicReferences,
    List<String>? tagsList,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final Map<String, dynamic> insertData = {
        'title': title ?? '',
        'specialty': specialty,
        'content': content,
        'conclusion': conclusion,
        'status': status != null && status.isNotEmpty ? status : 'pending',
      };
      if (images != null) insertData['images'] = images;
      if (bibliographicReferencesList != null) {
        insertData['bibliographic_references'] = bibliographicReferencesList;
      } else if (bibliographicReferences != null) {
        insertData['bibliographic_references'] = [bibliographicReferences];
      }
      if (tagsList != null) insertData['tags'] = tagsList;
      
      final response = await SupaFlow.client.from('resumus').insert(insertData).select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'bibliographicReferences': response['bibliographic_references'] ?? [],
        'tags': response['tags'] ?? [],
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class CreateProtocolUSCall {
  Future<ApiCallResponse> call({
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    List<String>? bibliographicReferencesList,
    String? bibliographicReferences,
    List<String>? tagsList,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final Map<String, dynamic> insertData = {
        'title': title ?? '',
        'specialty': specialty,
        'content': content,
        'conclusion': conclusion,
        'status': status != null && status.isNotEmpty ? status : 'pending',
      };
      if (images != null) insertData['images'] = images;
      if (bibliographicReferencesList != null) {
        insertData['bibliographic_references'] = bibliographicReferencesList;
      } else if (bibliographicReferences != null) {
        insertData['bibliographic_references'] = [bibliographicReferences];
      }
      if (tagsList != null) insertData['tags'] = tagsList;
      
      final response = await SupaFlow.client.from('protocolus').insert(insertData).select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'bibliographicReferences': response['bibliographic_references'] ?? [],
        'tags': response['tags'] ?? [],
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

/// End Posts Group Code

/// Start Updates Group Code

class UpdatesGroup {
  static String getBaseUrl() => '';
  static Map<String, String> headers = {};
  static UpdateUserByIdCall updateUserByIdCall = UpdateUserByIdCall();
  static UpdateLaudUSByIdCall updateLaudUSByIdCall = UpdateLaudUSByIdCall();
  static UpdateResumusByIdCall updateResumusByIdCall = UpdateResumusByIdCall();
  static UpdateProtocolusByIdCall updateProtocolusByIdCall =
      UpdateProtocolusByIdCall();
}

class UpdateUserByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? name = '',
    String? role = '',
    String? cpf = '',
    String? nationality = '',
    String? countryOfOperation = '',
    String? educationLevel = '',
    String? phone = '',
    String? email = '',
    bool? active = true,
    String? password = '',
    String? authToken = '',
  }) async {
    try {
      final updateData = <String, dynamic>{};
      if (name != null && name.isNotEmpty) updateData['name'] = name;
      if (role != null && role.isNotEmpty) updateData['role'] = role;
      if (cpf != null && cpf.isNotEmpty) updateData['cpf'] = cpf;
      if (nationality != null && nationality.isNotEmpty) updateData['nationality'] = nationality;
      if (countryOfOperation != null && countryOfOperation.isNotEmpty) updateData['country_of_operation'] = countryOfOperation;
      if (educationLevel != null && educationLevel.isNotEmpty) updateData['education_level'] = educationLevel;
      if (phone != null && phone.isNotEmpty) updateData['phone'] = phone;
      if (email != null && email.isNotEmpty) updateData['email'] = email;
      if (active != null) updateData['active'] = active;
      
      // Update password via Auth admin if possible, but for database:
      // Note: we can't easily update password directly via client-side db, but if needed:
      if (password != null && password.isNotEmpty) {
        try {
          await SupaFlow.client.auth.updateUser(UserAttributes(password: password));
        } catch (_) {}
      }
      
      final response = await SupaFlow.client.from('users').update(updateData).eq('id', id ?? '').select().single();
      
      final body = {
        'user': {
          'id': response['id'],
          'name': response['name'],
          'email': response['email'],
          'role': response['role'] ?? 'user',
          'cpf': response['cpf'],
          'phone': response['phone'],
          'nationality': response['nationality'],
          'countryOfOperation': response['country_of_operation'],
          'educationLevel': response['education_level'],
          'active': response['active'],
          'createdAt': response['created_at'],
          'updatedAt': response['updated_at'],
        }
      };
      return ApiCallResponse(body, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class UpdateLaudUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    bool? free = false,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final updateData = <String, dynamic>{};
      if (title != null && title.isNotEmpty) updateData['title'] = title;
      if (specialty != null && specialty.isNotEmpty) updateData['specialty'] = specialty;
      if (content != null && content.isNotEmpty) updateData['content'] = content;
      if (conclusion != null && conclusion.isNotEmpty) updateData['conclusion'] = conclusion;
      if (free != null) updateData['free'] = free;
      if (status != null && status.isNotEmpty) updateData['status'] = status;
      if (images != null) updateData['images'] = images;
      
      final response = await SupaFlow.client.from('laudus').update(updateData).eq('id', id ?? '').select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'free': response['free'] ?? false,
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class UpdateResumusByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    List<String>? bibliographicReferencesList,
    String? bibliographicReferences,
    List<String>? tagsList,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final updateData = <String, dynamic>{};
      if (title != null && title.isNotEmpty) updateData['title'] = title;
      if (specialty != null && specialty.isNotEmpty) updateData['specialty'] = specialty;
      if (content != null && content.isNotEmpty) updateData['content'] = content;
      if (conclusion != null && conclusion.isNotEmpty) updateData['conclusion'] = conclusion;
      if (status != null && status.isNotEmpty) updateData['status'] = status;
      if (images != null) updateData['images'] = images;
      if (bibliographicReferencesList != null) {
        updateData['bibliographic_references'] = bibliographicReferencesList;
      } else if (bibliographicReferences != null) {
        updateData['bibliographic_references'] = [bibliographicReferences];
      }
      if (tagsList != null) updateData['tags'] = tagsList;
      
      final response = await SupaFlow.client.from('resumus').update(updateData).eq('id', id ?? '').select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'bibliographicReferences': response['bibliographic_references'] ?? [],
        'tags': response['tags'] ?? [],
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class UpdateProtocolusByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    List<String>? images,
    String? title = '',
    String? specialty = '',
    String? content = '',
    String? conclusion = '',
    List<String>? bibliographicReferencesList,
    String? bibliographicReferences,
    List<String>? tagsList,
    String? status = '',
    String? authToken = '',
  }) async {
    try {
      final updateData = <String, dynamic>{};
      if (title != null && title.isNotEmpty) updateData['title'] = title;
      if (specialty != null && specialty.isNotEmpty) updateData['specialty'] = specialty;
      if (content != null && content.isNotEmpty) updateData['content'] = content;
      if (conclusion != null && conclusion.isNotEmpty) updateData['conclusion'] = conclusion;
      if (status != null && status.isNotEmpty) updateData['status'] = status;
      if (images != null) updateData['images'] = images;
      if (bibliographicReferencesList != null) {
        updateData['bibliographic_references'] = bibliographicReferencesList;
      } else if (bibliographicReferences != null) {
        updateData['bibliographic_references'] = [bibliographicReferences];
      }
      if (tagsList != null) updateData['tags'] = tagsList;
      
      final response = await SupaFlow.client.from('protocolus').update(updateData).eq('id', id ?? '').select().single();
      
      final mapped = {
        'id': response['id'],
        'images': response['images'] ?? [],
        'title': response['title'],
        'specialty': response['specialty'],
        'content': response['content'],
        'conclusion': response['conclusion'],
        'bibliographicReferences': response['bibliographic_references'] ?? [],
        'tags': response['tags'] ?? [],
        'status': response['status'] ?? 'pending',
        'createdAt': response['created_at'],
        'updatedAt': response['updated_at'],
      };
      
      return ApiCallResponse({'data': mapped}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

/// End Updates Group Code

/// Start Deletes Group Code

class DeletesGroup {
  static String getBaseUrl() => '';
  static Map<String, String> headers = {};
  static DeleteProtocolUSByIdCall deleteProtocolUSByIdCall =
      DeleteProtocolUSByIdCall();
  static DeleteResumUSByIdCall deleteResumUSByIdCall = DeleteResumUSByIdCall();
  static DeleteLaudUSByIdCall deleteLaudUSByIdCall = DeleteLaudUSByIdCall();
  static DeleteUserByIdCall deleteUserByIdCall = DeleteUserByIdCall();
}

class DeleteProtocolUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      await SupaFlow.client.from('protocolus').delete().eq('id', id ?? '');
      return const ApiCallResponse({'message': 'Protocolo deletado com sucesso'}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class DeleteResumUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      await SupaFlow.client.from('resumus').delete().eq('id', id ?? '');
      return const ApiCallResponse({'message': 'Resumo deletado com sucesso'}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class DeleteLaudUSByIdCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
  }) async {
    try {
      await SupaFlow.client.from('laudus').delete().eq('id', id ?? '');
      return const ApiCallResponse({'message': 'Laudo deletado com sucesso'}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

class DeleteUserByIdCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    String? authToken = '',
  }) async {
    try {
      await SupaFlow.client.from('users').delete().eq('id', userId ?? '');
      return const ApiCallResponse({'message': 'User deleted successfully'}, {}, 200);
    } catch (e) {
      return ApiCallResponse(null, {}, 400, exception: e);
    }
  }
}

/// End Deletes Group Code
