class Resource<T> {
  final Status status;
  final T? data;
  final String? message;

  const Resource._({
    required this.status,
    this.data,
    this.message,
  });

  factory Resource.success(T data) =>
      Resource._(status: Status.success, data: data);

  factory Resource.loading() =>
      const Resource._(status: Status.loading);

  factory Resource.error(String message) =>
      Resource._(status: Status.error, message: message);
}

enum Status { loading, success, error }
