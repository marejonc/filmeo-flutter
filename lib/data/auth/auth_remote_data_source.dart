import 'package:chopper/chopper.dart';
import 'package:filmeo/data/auth/dtos/create_request_token_response_dto.dart';
import 'package:filmeo/data/auth/dtos/create_session_request_dto.dart';
import 'package:filmeo/data/auth/dtos/create_session_response_dto.dart';
import 'package:filmeo/data/auth/dtos/validate_token_request_dto.dart';
import 'package:filmeo/data/auth/dtos/validate_token_response_dto.dart';
import 'package:filmeo/data/networking/unauthorized_api_client.dart';
import 'package:injectable/injectable.dart';

part 'auth_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class AuthRemoteDataSource extends ChopperService {
  @factoryMethod
  static AuthRemoteDataSource create(UnauthorizedApiClient client) => _$AuthRemoteDataSource(client);

  @GET(path: '/3/authentication/token/new')
  Future<Response<CreateRequestTokenResponseDto>> createRequestToken();

  @POST(path: '/3/authentication/token/validate_with_login')
  Future<Response<ValidateTokenResponseDto>> validateTokenWithLogin(
    @Body() ValidateTokenRequestDto dto,
  );

  @POST(path: '/3/authentication/session/new')
  Future<Response<CreateSessionResponseDto>> createSession(
    @Body() CreateSessionRequestDto dto,
  );
}
