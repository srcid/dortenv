import 'dart:io' show Platform;

/// Expand a env vars in the given string
///
/// This fuction takes a string [raw], and expands all shell-like variables to
/// to their value in system's environment, or to ("") empty string if the value
/// isn't defined.
String expandEnvVars(
  final String raw, {
  final Map<String, String>? environment,
}) {
  final envs = environment ?? Platform.environment;
  final envVarsPattern = RegExp(
    r'(?<!\\)\$(\{[A-Za-z_][A-Za-z_0-9]*\}|[A-Za-z_][A-Za-z_0-9]*)',
  );

  return raw.replaceAllMapped(envVarsPattern, (Match m) {
    final matchStr = m[0]!;
    final varName = matchStr[1] == '{'
        ? matchStr.substring(2, matchStr.length - 1)
        : matchStr.substring(1);
    final expanded = envs[varName] ?? "";
    return expanded;
  });
}
