/// Statuses of an order that the app treats specially.
enum SalesOrderStatus {
  delivered('Delivered');

  const SalesOrderStatus(this.apiValue);

  final String apiValue;
}
