class OdooConfig {
  static const baseUrl = 'https://zamwave.meritsoftsolutions.com';
  static const database = 'DemoDB';
  static const _authenticate = '/web/session/authenticate';

  static const String jsonRpcPath = '/jsonrpc';

  //
  static String get fullEndpoint => "$baseUrl$jsonRpcPath";

  static String get authenticateUrl => "$baseUrl$_authenticate";
}
