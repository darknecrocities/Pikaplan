// Use a robust conditional export to fully isolate native FFI from Web builds
export 'local_llm_service_stub.dart'
  if (dart.library.io) 'local_llm_service_native.dart'
  if (dart.library.js) 'local_llm_service_web.dart'
  if (dart.library.html) 'local_llm_service_web.dart';
