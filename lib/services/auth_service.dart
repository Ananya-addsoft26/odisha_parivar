import 'dart:convert';

import 'package:get/get.dart';

import '../data/api_client.dart';
import '../data/api_response.dart';
import '../data/models/login_request_model.dart';
import '../data/models/login_response_model.dart';
import '../data/models/signup_request_model.dart';
import '../data/models/user_model.dart';
import '../launcher/app_flavor.dart';
import 'exception_handler_service.dart';
import 'logger_service.dart';
import 'secure_storage_service.dart';

/// Authentication service handling login, session persistence, and logout (SRS Section 4).
class AuthService extends GetxService {
  AuthService({
    ApiClient? apiClient,
    SecureStorageService? storageService,
    ExceptionHandlerService? exceptionHandler,
    LoggerService? logger,
  })  : _apiClientOverride = apiClient,
        _storageOverride = storageService,
        _exceptionOverride = exceptionHandler,
        _loggerOverride = logger;

  final ApiClient? _apiClientOverride;
  final SecureStorageService? _storageOverride;
  final ExceptionHandlerService? _exceptionOverride;
  final LoggerService? _loggerOverride;

  static const String _keyDevRegisteredProfile = 'dev_registered_profile';

  ApiClient get _apiClient => _apiClientOverride ?? Get.find<ApiClient>();
  SecureStorageService get _storage =>
      _storageOverride ?? Get.find<SecureStorageService>();
  ExceptionHandlerService get _exceptionHandler =>
      _exceptionOverride ?? Get.find<ExceptionHandlerService>();
  LoggerService get _logger => _loggerOverride ?? Get.find<LoggerService>();

  Future<bool> isLoggedIn() async {
    final token = await _storage.read(SecureStorageService.keyAccessToken);
    return token != null && token.isNotEmpty;
  }

  Future<String?> getAccessToken() {
    return _storage.read(SecureStorageService.keyAccessToken);
  }

  Future<UserModel?> getSavedUser() async {
    final raw = await _storage.read(SecureStorageService.keyUserJson);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (e, st) {
      _logger.error('Failed to decode saved user', error: e, stackTrace: st);
      return null;
    }
  }

  Future<ApiResponse<LoginResponseModel>> login(
    LoginRequestModel request,
  ) async {
    if (AppFlavor.enableMockAuth) {
      return _mockDevLogin(request);
    }

    try {
      final response = await _apiClient.post<LoginResponseModel>(
        '/auth/login',
        data: request.toJson(),
        decoder: (json) => LoginResponseModel.fromJson(
          (json as Map<String, dynamic>?) ?? <String, dynamic>{},
        ),
      );

      final loginData = response.data;
      if (response.success &&
          loginData != null &&
          loginData.accessToken.isNotEmpty) {
        await _persistSession(loginData);
        return response;
      }

      return ApiResponse<LoginResponseModel>.failure(
        message: response.message ?? 'Authentication failed.',
        statusCode: response.statusCode,
      );
    } catch (e, st) {
      final message = _exceptionHandler.handleError(e, st);
      return ApiResponse<LoginResponseModel>.failure(message: message);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> register(
    SignupRequestModel request,
  ) async {
    if (AppFlavor.enableMockAuth) {
      return _mockDevRegister(request);
    }

    try {
      final response = await _apiClient.post<Map<String, dynamic>>(
        '/auth/register',
        data: request.toJson(),
        decoder: (json) =>
            (json as Map<String, dynamic>?) ?? <String, dynamic>{},
      );
      if (response.success) {
        return response;
      }
      return ApiResponse<Map<String, dynamic>>.failure(
        message: response.message ?? 'Registration could not be completed.',
        statusCode: response.statusCode,
      );
    } catch (e, st) {
      final message = _exceptionHandler.handleError(e, st);
      return ApiResponse<Map<String, dynamic>>.failure(message: message);
    }
  }

  Future<ApiResponse<LoginResponseModel>> _mockDevLogin(
    LoginRequestModel request,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final identifier = request.identifier.trim();
    final isGovt = request.portalType == 'GOVERNMENT_CMS';

    // Reuse profile info if user previously submitted dev registration with matching email/mobile.
    UserModel? registeredUser;
    final savedRegRaw = await _storage.read(_keyDevRegisteredProfile);
    if (savedRegRaw != null && savedRegRaw.isNotEmpty) {
      try {
        final map = jsonDecode(savedRegRaw) as Map<String, dynamic>;
        final matchesEmail =
            map['email']?.toString().toLowerCase() == identifier.toLowerCase();
        final matchesMobile = map['mobile']?.toString() == identifier;
        if (matchesEmail || matchesMobile) {
          registeredUser = UserModel.fromJson(map);
        }
      } catch (_) {
        // Ignore malformed local dev cache.
      }
    }

    final displayName = registeredUser?.name ??
        (isGovt
            ? 'Department Official'
            : _deriveDisplayNameFromIdentifier(identifier));

    final user = UserModel(
      id: registeredUser?.id ?? 'dev-user-001',
      name: displayName,
      email: registeredUser?.email ??
          (identifier.contains('@') ? identifier : '$identifier@odishaparibar.in'),
      mobile: registeredUser?.mobile ??
          (!identifier.contains('@') ? identifier : null),
      role: isGovt ? UserRole.departmentOfficial : UserRole.endUser,
      registrationNo: registeredUser?.registrationNo ?? 'OP-POI-2026-000001',
      registrationCategory:
          registeredUser?.registrationCategory ?? 'PRAVASI_ODIA_INDIA',
      approvalStatus: 'APPROVED',
      location: registeredUser?.location ?? 'Bhubaneswar, Odisha',
    );

    final session = LoginResponseModel(
      accessToken: 'dev-jwt-token-${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'dev-refresh-token',
      user: user,
    );

    await _persistSession(session);
    _logger.info(
      'Development mock login succeeded for $identifier (${user.role.code})',
      tag: 'AuthService',
    );

    return ApiResponse<LoginResponseModel>.success(
      data: session,
      message: 'Signed in (Development Mode)',
      statusCode: 200,
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> _mockDevRegister(
    SignupRequestModel request,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final user = UserModel(
      id: 'dev-reg-${DateTime.now().millisecondsSinceEpoch}',
      name: request.name.trim(),
      email: request.email.trim(),
      mobile: request.mobile.trim(),
      role: UserRole.endUser,
      registrationNo: 'OP-REG-2026-000101',
      registrationCategory: request.category.code,
      approvalStatus: 'APPROVED',
      location: '${request.city.trim()}, ${request.country.trim()}',
    );
    await _storage.write(_keyDevRegisteredProfile, jsonEncode(user.toJson()));
    _logger.info(
      'Development mock registration saved for ${request.email}',
      tag: 'AuthService',
    );
    return ApiResponse<Map<String, dynamic>>.success(
      data: {'registered': true, 'user': user.toJson()},
      message: 'Registration submitted (Development Mode)',
      statusCode: 201,
    );
  }

  String _deriveDisplayNameFromIdentifier(String identifier) {
    if (identifier.contains('@')) {
      final local = identifier.split('@').first;
      final parts = local
          .split(RegExp(r'[._-]+'))
          .where((part) => part.isNotEmpty)
          .map((part) => '${part[0].toUpperCase()}${part.substring(1)}');
      final formatted = parts.join(' ');
      if (formatted.isNotEmpty) return formatted;
    }
    return 'Pravasi Odia Member';
  }

  Future<void> _persistSession(LoginResponseModel session) async {
    await _storage.write(
      SecureStorageService.keyAccessToken,
      session.accessToken,
    );
    if (session.refreshToken != null) {
      await _storage.write(
        SecureStorageService.keyRefreshToken,
        session.refreshToken!,
      );
    }
    await _storage.write(
      SecureStorageService.keyUserJson,
      jsonEncode(session.user.toJson()),
    );
  }

  Future<void> logout() async {
    await _storage.delete(SecureStorageService.keyAccessToken);
    await _storage.delete(SecureStorageService.keyRefreshToken);
    await _storage.delete(SecureStorageService.keyUserJson);
    _logger.info('User session cleared on logout', tag: 'AuthService');
  }
}
