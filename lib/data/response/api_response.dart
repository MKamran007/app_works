import 'package:app_works/data/response/status.dart';

class ApiResponse<T>{
  Status? status;
  T? data;
  String? messages;

  ApiResponse(this.status, this.messages, this.data);

  ApiResponse.loading() : status = Status.LOADING;

  ApiResponse.completed(this.data) : status = Status.COMPLETE;

  ApiResponse.error(this.messages) : status = Status.ERROR;

  @override
  String toString() {
    return "Status: $status \n Message: $messages \n Data: $data";
  }

}