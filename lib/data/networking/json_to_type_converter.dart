// ignore_for_file: avoid_dynamic_calls

import 'dart:convert';

import 'package:chopper/chopper.dart';

class CustomJsonConverter extends JsonConverter {
  const CustomJsonConverter(this.typeToJsonFactoryMap);

  final Map<Type, Function> typeToJsonFactoryMap;

  @override
  Response<BodyType> convertResponse<BodyType, InnerType>(
    Response<dynamic> response,
  ) {
    if (response.body == null || response.body == '') {
      if (isListType<BodyType>()) {
        return response.copyWith(body: <InnerType>[] as BodyType);
      }
      return response.copyWith();
    }

    if (typeToJsonFactoryMap[InnerType] != null) {
      final body = fromJsonData<BodyType, InnerType>(
        response.body as String,
        typeToJsonFactoryMap[InnerType]!,
      );

      return response.copyWith(body: body);
    }

    return response as Response<BodyType>;
  }

  T fromJsonData<T, InnerType>(String jsonData, Function jsonParser) {
    if (jsonData.isEmpty) {
      if (isListType<T>()) {
        return <InnerType>[] as T;
      }
      return null as T;
    }

    try {
      final jsonMap = json.decode(jsonData);

      if (jsonMap is List) {
        return jsonMap.map((item) {
              return jsonParser(item as Map<String, dynamic>) as InnerType;
            }).toList()
            as T;
      }
      return jsonParser(jsonMap) as T;
    } on Exception catch (_) {
      if (isListType<T>()) {
        return <InnerType>[] as T;
      }
      return null as T;
    }
  }

  bool isListType<T>() {
    return T.toString().startsWith('List<') || T == List;
  }

  @override
  Response<BodyType> convertError<BodyType, InnerType>(
    Response<dynamic> response,
  ) {
    final errorBody = response.body;

    final newResponse = Response(response.base, null);

    if (errorBody is String && errorBody.isNotEmpty) {
      try {
        final jsonMap = json.decode(errorBody) as Map<String, dynamic>;

        final parsedError = fromJsonData<BodyType, InnerType>(
          json.encode(jsonMap),
          typeToJsonFactoryMap[InnerType]!,
        );
        return newResponse.copyWith(bodyError: parsedError);
      } on Exception catch (_) {
        return newResponse.copyWith(bodyError: Exception(errorBody));
      }
    }

    return newResponse.copyWith(bodyError: Exception('Unknown error'));
  }
}
