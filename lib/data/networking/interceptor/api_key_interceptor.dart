import 'dart:async';

import 'package:chopper/chopper.dart';
import 'package:filmeo/data/networking/api_key.dart';

final class ApiKeyInterceptor implements Interceptor {
  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(Chain<BodyType> chain) {
    final request = chain.request.copyWith(
      parameters: {...chain.request.parameters, 'api_key': apiKey},
    );

    return chain.proceed(request);
  }
}
