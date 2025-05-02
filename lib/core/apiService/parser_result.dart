class FetchData {
  dynamic data;
  String? error;

  FetchData({
   this.data,
   this.error,
  });

  @override
  String toString () {
    return "FetchData(data: $data, error: $error)";
  }
}