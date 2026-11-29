import 'package:ad_hub/ad_hub.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _cfg([Map<String, dynamic> extra = const {}]) => {
      'schemaVersion': 1,
      'app': 'demo',
      'enabled': true,
      'mediation': 'max',
      'maxSdkKey': 'k',
      'testMode': true,
      ...extra,
    };

void main() {
  test('testDeviceIds：没写时为空列表（旧配置照常可用）', () {
    expect(AdHubConfig.tryParse(_cfg(), 'demo')!.testDeviceIds, isEmpty);
  });

  test('testDeviceIds：去掉空串和首尾空格', () {
    final c = AdHubConfig.tryParse(
        _cfg({
          'testDeviceIds': [' 00000000-1111-2222-3333-444444444444 ', '', 3]
        }),
        'demo')!;
    expect(c.testDeviceIds, ['00000000-1111-2222-3333-444444444444']);
  });

  test('privacyPolicyUrl / termsOfServiceUrl：没写时为空（不弹同意流程）', () {
    final c = AdHubConfig.tryParse(_cfg(), 'demo')!;
    expect(c.privacyPolicyUrl, isEmpty);
    expect(c.termsOfServiceUrl, isEmpty);
  });

  test('privacyPolicyUrl / termsOfServiceUrl：读取并去掉首尾空格', () {
    final c = AdHubConfig.tryParse(
        _cfg({'privacyPolicyUrl': ' https://a.com/p ', 'termsOfServiceUrl': 'https://a.com/t'}), 'demo')!;
    expect(c.privacyPolicyUrl, 'https://a.com/p');
    expect(c.termsOfServiceUrl, 'https://a.com/t');
  });
}
