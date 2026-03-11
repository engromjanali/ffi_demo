import 'dart:ffi'; // For FFI (Foreign Function Interface)
import 'dart:io';  // For Platform (checking if Android, iOS, Windows, etc.)

// -----------------------------------------------------------------------------
// 1. Loading the Native C Library
// -----------------------------------------------------------------------------
// We need to find the correct dynamic library file based on the OS we are on.
const String _libName = 'native_math';

final DynamicLibrary _dylib = () {
  if (Platform.isMacOS || Platform.isIOS) {
    // On Apple platforms, it's bundled as a .framework
    return DynamicLibrary.open('$_libName.framework/$_libName');
  }
  if (Platform.isAndroid || Platform.isLinux) {
    // On Linux and Android, it's a .so file
    return DynamicLibrary.open('lib$_libName.so');
  }
  if (Platform.isWindows) {
    // On Windows, it's a .dll file
    return DynamicLibrary.open('$_libName.dll');
  }
  throw UnsupportedError('Unknown platform: ${Platform.operatingSystem}');
}();

// -----------------------------------------------------------------------------
// 2. Defining the C Function Signatures
// -----------------------------------------------------------------------------
// What does the C function look like?
// int sum(int a, int b);
typedef CSumFunction = Int32 Function(Int32 a, Int32 b);
typedef CMultiplyFunction = Int32 Function(Int32 a, Int32 b);

// What should the Dart function look like?
// int sum(int a, int b);
typedef DartSumFunction = int Function(int a, int b);
typedef DartMultiplyFunction = int Function(int a, int b);

// -----------------------------------------------------------------------------
// 3. Linking the C Functions to Dart
// -----------------------------------------------------------------------------
// We look up the 'sum' symbol in the C library and convert it to a Dart function.
final DartSumFunction _sumNative = _dylib
    .lookup<NativeFunction<CSumFunction>>('sum')
    .asFunction();

// We do the same for 'multiply'.
final DartMultiplyFunction _multiplyNative = _dylib
    .lookup<NativeFunction<CMultiplyFunction>>('multiply')
    .asFunction();

// -----------------------------------------------------------------------------
// 4. Exporting the Dart Functions for use in our App
// -----------------------------------------------------------------------------
int sum(int a, int b) {
  return _sumNative(a, b);
}

int multiply(int a, int b) {
  return _multiplyNative(a, b);
}
