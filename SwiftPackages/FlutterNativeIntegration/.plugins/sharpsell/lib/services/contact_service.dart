import 'dart:async';
import 'dart:convert';

import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/js_mobile.dart'
    if (dart.library.js) 'package:universal_html/js.dart' as js;
import 'package:universal_platform/universal_platform.dart';

/// A simplified device contact used by CommWiz phonebook listing.
class DeviceContact {
  const DeviceContact({
    required this.displayName,
    required this.phoneNumbers,
  });

  final String displayName;
  final List<String> phoneNumbers;
}

class ContactService {
  static bool _isJsFunctionInjected = false;
  static final RegExp _indianMobileNumberPattern = RegExp(r'^[6-9]\d{9}$');

  /// Returns true when [value] is a 10-digit Indian mobile number.
  static bool isValidIndianMobileNumber(String value) {
    return _indianMobileNumberPattern.hasMatch(value);
  }

  /// Strips common Indian phone formatting and returns a valid 10-digit
  /// mobile number, or null.
  static String? normalizeIndianMobileNumber(String selectedContactNumber) {
    String contactNumber = selectedContactNumber
        .replaceAll('+91', '')
        .replaceAll(' ', '')
        .replaceAll('(', '')
        .replaceAll(')', '')
        .replaceAll('-', '');
    contactNumber = contactNumber.startsWith('0')
        ? contactNumber.replaceFirst('0', '')
        : contactNumber;
    if (isValidIndianMobileNumber(contactNumber)) {
      return contactNumber;
    }
    return null;
  }

  /// Returns contacts with at least one phone number.
  ///
  /// On web, listing the full address book is unavailable — returns an empty
  /// list. Callers should request contacts permission before invoking this
  /// on native platforms.
  static Future<List<DeviceContact>> getDeviceContacts() async {
    if (UniversalPlatform.isWeb) {
      return const <DeviceContact>[];
    }

    try {
      final List<Contact> contacts = await FlutterContacts.getAll(
        properties: {ContactProperty.name, ContactProperty.phone},
      );

      final List<DeviceContact> result = <DeviceContact>[];
      for (final Contact contact in contacts) {
        final List<String> phones = contact.phones
            .map((Phone phone) => phone.number.trim())
            .where((String value) => value.isNotEmpty)
            .toList(growable: false);
        if (phones.isEmpty) continue;

        final String name = (contact.displayName ?? '').trim();
        result.add(
          DeviceContact(
            displayName: name.isEmpty ? phones.first : name,
            phoneNumbers: phones,
          ),
        );
      }
      return result;
    } on PlatformException catch (e) {
      Log.e(
        'Sharpsell - PlatformException loading device contacts: '
        '${e.code} - ${e.message}',
      );
      return const <DeviceContact>[];
    } catch (e, stackTrace) {
      Log.e('Sharpsell - Error loading device contacts: $e\n$stackTrace');
      return const <DeviceContact>[];
    }
  }

  static Future<bool> checkMobileNumberIsAvailableInContacts(
    String? mobileNumber,
  ) async {
    if (mobileNumber == null) {
      return false;
    }
    if (UniversalPlatform.isWeb) {
      return false;
    }
    final List<Contact> contacts = await FlutterContacts.getAll(
      properties: {ContactProperty.phone},
      filter: ContactFilter.phone(mobileNumber),
    );
    return contacts.isNotEmpty;
  }

  static void _ensureJsFunctionInjected(BuildContext context) {
    if (_isJsFunctionInjected) return;

    if (UniversalPlatform.isWeb) {
      try {
        const jsCode = '''
          (function() {
            console.log(`Checking if it is already injected \${typeof window.openDeviceContactPicker}`);
            if (typeof window.openDeviceContactPicker === 'undefined') {
              window.openDeviceContactPicker = async function openDeviceContactPicker() {
                try {
                  console.log('Opening contact picker via Contact Picker API');
                  // Check if Contact Picker API is supported
                  if (!('contacts' in navigator && 'ContactsManager' in window)) {
                    console.error('Contact Picker API is not supported in this browser');
                    return null;
                  }
                  console.log('Contact Picker API is supported');

                  // Request contact properties: name and telephone numbers
                  const properties = ['name', 'tel'];
                  const options = { multiple: false };

                  // Open contact picker - must be called from user gesture
                  const contacts = await navigator.contacts.select(properties, options);
                  console.log('Contacts selected:', contacts);
                  if (!contacts || contacts.length === 0) {
                    return null;
                  }

                  const contact = contacts[0];

                  // Format the contact data to match the expected structure
                  // Contact.name is an array, join them if multiple
                  const displayName = contact.name && contact.name.length > 0
                    ? contact.name.join(', ')
                    : '';

                  // Contact.tel is an array of phone numbers
                  const phones = contact.tel && contact.tel.length > 0
                    ? contact.tel.map(phone => ({
                        value: phone,
                        label: 'phone'
                      }))
                    : [];

                  const formattedContact = {
                    displayName: displayName,
                    phones: phones
                  };
                  console.log('Formatted contact:', formattedContact);
                  return formattedContact;
                } catch (error) {
                  console.error('Error in contact picker:', error);
                  return null;
                }
              };
            }
          })();
        ''';
        final res = js.context.callMethod('eval', [jsCode]);
        print("JS injection result: $res");
        _isJsFunctionInjected = true;
        Log.i("Sharpsell - Contact picker JavaScript function injected");
      } catch (e) {
        Log.e("Sharpsell - Error injecting contact picker function: $e");
      }
    }
  }

  static Future<Contact?> openDeviceContactPicker(BuildContext context) async {
    if (UniversalPlatform.isWeb) {
      try {
        _ensureJsFunctionInjected(context);

        // Ensure the Promise is properly awaited by wrapping it
        final jsResult = await _callAsyncJsFunction('openDeviceContactPicker', []);

        if (jsResult == null) {
          return null;
        }
        final resultMap = _jsObjectToMap(jsResult);

        if (resultMap == null) {
          return null;
        }

        final displayName = resultMap['displayName'] as String? ?? '';
        final phonesList = resultMap['phones'] as List?;

        if (phonesList == null || phonesList.isEmpty) {
          return null;
        }

        final List<Phone> phones = [];
        for (final phoneObj in phonesList) {
          if (phoneObj is Map) {
            final value = phoneObj['value'] as String? ?? '';
            phones.add(Phone(number: value));
          }
        }

        final contact = Contact(
          displayName: displayName,
          phones: phones,
        );

        return contact;
      } catch (e) {
        Log.e("Sharpsell - Error in web contact picker: $e");
        return null;
      }
    } else {
      try {
        final Contact? picked = await FlutterContacts.native.showPicker(
          properties: {ContactProperty.name, ContactProperty.phone},
        );
        return _contactFromPickerResult(
          fullName: picked?.displayName,
          phoneNumbers: picked?.phones
              .map((Phone phone) => phone.number)
              .where((String number) => number.isNotEmpty)
              .toList(),
        );
      } on PlatformException catch (e) {
        // Handle "Reply already submitted" error from contacts_service_plus plugin
        // This is a known bug in contacts_service_plus v0.0.2 where the plugin
        // tries to reply to the method channel result twice
        if (e.message?.contains("Reply already submitted") == true ||
            e.message?.contains("already submitted") == true) {
          Log.e(
              "Sharpsell - contacts_service_plus plugin error: Reply already submitted. This is a known issue with the plugin.");
        } else {
          Log.e("Sharpsell - PlatformException in contact picker: ${e.code} - ${e.message}");
        }
        return null;
      } catch (e, stackTrace) {
        Log.e("Sharpsell - Error in contact picker: $e\n$stackTrace");
        return null;
      }
    }
  }

  static Contact? _contactFromPickerResult({
    String? fullName,
    List<String>? phoneNumbers,
  }) {
    if (fullName == null && (phoneNumbers == null || phoneNumbers.isEmpty)) {
      Log.i("Sharpsell - user cancelled or invalid selection");
      return null;
    }
    if (phoneNumbers == null || phoneNumbers.isEmpty) {
      Log.i("Sharpsell - Selected contact has no phone numbers");
      return Contact(displayName: fullName ?? '');
    }
    return Contact(
      displayName: fullName ?? '',
      phones: phoneNumbers.map((number) => Phone(number: number)).toList(),
    );
  }

  /// Helper method to properly await async JavaScript functions
  /// This ensures Promises are correctly converted to Dart Futures
  static Future<dynamic> _callAsyncJsFunction(String functionName, List<dynamic> args) async {
    if (!UniversalPlatform.isWeb) {
      return null;
    }

    try {
      // Use a simpler approach: wrap the call in a Promise and use a callback mechanism
      final completer = Completer<dynamic>();
      final callbackId = 'contact_picker_cb_${DateTime.now().millisecondsSinceEpoch}';

      // Create a wrapper that calls the async function and stores the result as JSON string
      // This prevents JS interop from wrapping the object with metadata
      final wrapperCode = '''
        (function(funcName, args, callbackId) {
          const func = window[funcName];
          if (typeof func !== 'function') {
            window['__callback_' + callbackId] = JSON.stringify({ error: 'Function ' + funcName + ' is not defined', result: null });
            return;
          }

          Promise.resolve(func.apply(null, args))
            .then(function(result) {
              // Convert result to JSON string immediately to avoid interop wrapping
              window['__callback_' + callbackId] = JSON.stringify({ error: null, result: result });
            })
            .catch(function(error) {
              // Convert error to JSON string immediately
              window['__callback_' + callbackId] = JSON.stringify({
                error: error ? (error.message || String(error)) : 'Unknown error',
                result: null
              });
            });
        })
      ''';

      final wrapper = js.context.callMethod('eval', [wrapperCode]) as js.JsObject;
      wrapper.callMethod('call', [js.context, functionName, args, callbackId]);

      // Poll for the callback result
      final callbackKey = '__callback_$callbackId';
      int attempts = 0;
      const maxAttempts = 1000; // 10 seconds max wait (1000 * 10ms)

      while (attempts < maxAttempts && !completer.isCompleted) {
        await Future.delayed(const Duration(milliseconds: 10));

        try {
          // Check if callback result is available
          final hasCallback =
              js.context.callMethod('eval', ['typeof window.$callbackKey !== "undefined"']) as bool;

          if (hasCallback) {
            // Get the callback result as a JSON string (already stringified on JS side)
            final jsonString = js.context.callMethod('eval', ['window.$callbackKey']) as String;

            // Clean up
            js.context.callMethod('eval', ['delete window.$callbackKey;']);

            // Parse the JSON string directly - no interop wrapping!
            try {
              final resultMap = jsonDecode(jsonString) as Map<String, dynamic>;
              final error = resultMap['error'];
              if (error != null) {
                completer.completeError(Exception(error.toString()));
              } else {
                completer.complete(resultMap['result']);
              }
            } catch (e) {
              Log.e("Sharpsell - Error parsing callback JSON: $e");
              completer.completeError(Exception('Failed to parse callback result: $e'));
            }
            break;
          }
        } catch (e) {
          // Continue polling
          if (attempts % 100 == 0) {
            Log.i("Sharpsell - Still waiting for JS function result... (attempt $attempts)");
          }
        }

        attempts++;
      }

      if (!completer.isCompleted) {
        // Clean up on timeout
        try {
          js.context.callMethod('eval', ['delete window.$callbackKey;']);
        } catch (_) {}
        completer.completeError(
            Exception('Timeout: JavaScript function did not complete within 10 seconds'));
      }

      return await completer.future;
    } catch (e) {
      Log.e("Sharpsell - Error calling async JS function $functionName: $e");
      return null;
    }
  }

  static Map<String, dynamic>? _jsObjectToMap(dynamic jsObject) {
    if (jsObject == null) return null;

    if (UniversalPlatform.isWeb) {
      try {
        // If it's already a Map, return it directly
        if (jsObject is Map<String, dynamic>) {
          print(">>>>> map scenario");
          return jsObject;
        }

        // If it's a String (JSON), parse it directly
        if (jsObject is String) {
          print(">>>>> string scenario");
          return jsonDecode(jsObject) as Map<String, dynamic>?;
        }

        print(">>>>> conversion scenario");
        // For JS objects, convert to JSON string first to avoid interop wrapping
        // This ensures we get clean JSON without metadata
        const helperCode = '''
          (function(obj) {
            return JSON.stringify(obj);
          })
        ''';
        final stringifyHelper = js.context.callMethod('eval', [helperCode]) as js.JsObject;
        final jsonString = stringifyHelper.callMethod('call', [js.context, jsObject]) as String;
        print("Converted JS object to JSON string: $jsonString");
        return jsonDecode(jsonString) as Map<String, dynamic>?;
      } catch (e) {
        Log.e("Error converting JS object to map: $e");
        return null;
      }
    }

    return null;
  }
}
