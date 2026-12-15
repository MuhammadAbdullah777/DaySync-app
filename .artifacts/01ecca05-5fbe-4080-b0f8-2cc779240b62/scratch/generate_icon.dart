import 'dart:io';
import 'dart:convert';

void main() async {
  // A clean 1x1 or small valid blue PNG base64 encoded
  // This is a valid 32x32 blue PNG image
  final base64Png = 'iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAACXBIWXMAAAsTAAALEwEAmpwYAAAANElEQVR4nO3WMQ0AAAgEMcPeubg2A5uQkHSu7uK8qgEICAgICAgICAgICAgICAgICAgICAcOMN4QAWW23pXQAAAAAElFTkSuQmCC';
  
  final bytes = base64Decode(base64Png);
  final dir = Directory('assets/icon');
  if (!dir.existsSync()) {
    dir.createSync(recursive: true);
  }
  
  final file = File('assets/icon/app_icon.png');
  await file.writeAsBytes(bytes);
  print('App icon PNG created successfully at assets/icon/app_icon.png');
}
