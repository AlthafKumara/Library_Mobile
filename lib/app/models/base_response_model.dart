class BaseResponseModel<T> {
  final String status;
  final String message;
  final T? data;

  BaseResponseModel({required this.status, required this.message, this.data});

  bool get isSuccess => status == 'success';
  bool get isError => status == 'error';

  factory BaseResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json)? fromJsonT,
  ) {
    final status = json['status'] as String? ?? 'error';
    final isSuccess = status == 'success';

    return BaseResponseModel<T>(
      status: status,
      message: json['message'] as String? ?? '',
      // Only parse and assign data if status is success and data is present
      data:
          (isSuccess &&
              json.containsKey('data') &&
              json['data'] != null &&
              fromJsonT != null)
          ? fromJsonT(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson(Object Function(T value)? toJsonT) {
    final map = <String, dynamic>{'status': status, 'message': message};

    if (data != null && toJsonT != null) {
      map['data'] = toJsonT(data as T);
    }

    return map;
  }
}
