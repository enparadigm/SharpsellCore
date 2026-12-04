# SmartSell Plugin

## Sample Integration

```dart

/* ONLY BASE URLS REQUIRED FOR STAND ALONE APPS.
  * smartskill_base_url or leadgen_base_url required only if smartskill or leadgen
  * is integrated
  *
  * coreSdk -
  * user_meta, name, mobile_number, email is nullable
  * Rest of the fields are required when the app is run as a SDK
  *
  * exideLifeSdk -
  * name, mobile_number,user_group_id, user_unique_id are required fields
  * Rest of the fields are nullable
  * */
    const map = {
      'base_url': 'https://dev.enparadigm.com/smartsell-core-api/public/index.php/v2/',
      'smartskill_base_url': '',
      'leadgen_base_url': '',
      'company_unique_id': 'kotaklife',
    'user_unique_id': '9999999999',
    'user_group_id': 249,
    'country_code': null,
    'user_meta': null,
    'name': null,
    'mobile_number': null,
    'email': null,
  };
  await SmartSell().initialize(initData: json.encode(map));
  runApp(MaterialApp(home: SmartSell().smartsell));

```

## Additional Methods
```dart

// this method can be called to clear all Smartsell data
SmartSell().clearData();

// this method can be used to show a smartsell notification
// it accepts a json string of the Remote message data that we receive from firebase
RemoteMessage message = remoteMsgFromFcm;
SmartSell().showNotification(json.encode(message.data));

```