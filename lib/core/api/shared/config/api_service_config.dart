class ApiServiceConfig {
  final bool enableLogging;
  final bool enableRetry;
  final bool enableRequestId;
  final bool enableTracking;

  const ApiServiceConfig({
    this.enableLogging = true,
    this.enableRetry = true,
    this.enableRequestId = true,
    this.enableTracking = true,
  });
}
