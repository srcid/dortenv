import 'package:dortenv/dortenv.dart';
import 'package:test/test.dart';

void main() {
  test('expandEnvVars: expand env vars', () {
    final environment = {
      'HOME': '/home/johngalt',
      'FLUTTER_ROOT':
          '/home/johngalt/.local/opt/asdf/installs/flutter/3.38.5-stable',
    };
    for (final [raw, expectedExpanded] in [
      [r'$HOME', '/home/johngalt'],
      [r'$HOME/folder/file', '/home/johngalt/folder/file'],
      [r'$home', ''],
      [r'${home}', ''],
      [r'A${HOME}S', 'A/home/johngaltS'],
      [
        r'$FLUTTER_ROOT',
        '/home/johngalt/.local/opt/asdf/installs/flutter/3.38.5-stable',
      ],
      [r'$__teste__', ''],
      [r'$var_iable', ''],
      [r'$v99', ''],
      [r'notavar', 'notavar'],
      [r'\$alsonotavar', r'\$alsonotavar'],
    ]) {
      expect(expandEnvVars(raw, environment: environment), expectedExpanded);
    }
  });
}
