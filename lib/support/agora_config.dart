class AgoraConfig {
  // Get your App ID from https://console.agora.io/
  static const String appId = "5e342e05fe1e4081acd146c828b5a08b";

  // You can use a temporary token or generate one from your server
  static const String token = ""; // Leave empty for testing

  // Channel name for your academy (you can make it dynamic per class)
  static String getClassChannel(String subjectId) {
    return "academy_class_$subjectId";
  }
}