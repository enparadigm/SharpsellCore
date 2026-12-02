enum ApiState { start, success, error }

class ApiResponse<S, E> {
  S? response;
  E? errorResponse;
  ApiState state;
  String errorMessage;
  int code;

  ApiResponse({
    this.response,
    this.errorResponse,
    required this.state,
    this.errorMessage = "",
    required this.code,
  });

  ApiResponse.start() : this(state: ApiState.start, code: -1);

  ApiResponse.success({S? response, int code = 200})
      : this(
          response: response,
          errorResponse: null,
          state: ApiState.success,
          errorMessage: "",
          code: code,
        );

  ApiResponse.error({
    E? errorResponse,
    String errorMessage = "Something went wrong. Please check your internet connection and try again!!",
    int code = -1,
  }) : this(
          response: null,
          errorResponse: errorResponse,
          state: ApiState.error,
          errorMessage: errorMessage,
          code: code,
        );

  bool get isSuccess => state == ApiState.success;
}
