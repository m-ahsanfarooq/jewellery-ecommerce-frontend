class EcomApiResponse<T> {
  final String status;
  final String? message;
  final int? code;
  final T? data;

  EcomApiResponse({required this.status, this.message, this.code, this.data});

  @override
  String toString() {
    String str = '';
    str += 'status: $status\n';
    str += 'message: $message\n';
    str += 'code: $code\n';
    str += 'data: $data';
    return str;
  }
}
