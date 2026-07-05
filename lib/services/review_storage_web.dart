// ignore_for_file: deprecated_member_use

import 'dart:html' as html;

String? reviewStorageRead(String key) => html.window.localStorage[key];

void reviewStorageWrite(String key, String value) {
  html.window.localStorage[key] = value;
}