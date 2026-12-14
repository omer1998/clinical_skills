// Serves `build/web` locally with COOP/COEP headers (required for Flutter Wasm
// and OPFS SQLite) and SPA fallback to `index.html`.
// Run: dart run tool/serve_web.dart [port]
import 'dart:io';

Future<void> main(List<String> args) async {
  final port = args.isNotEmpty ? (int.tryParse(args.first) ?? 8080) : 8080;
  final root = Directory('build/web');
  if (!root.existsSync()) {
    stderr.writeln('build/web not found. Run `flutter build web --release --wasm` first.');
    exit(1);
  }

  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('Serving release build/web at http://127.0.0.1:$port');

  await for (final request in server) {
    final rawPath = request.uri.path == '/' ? '/index.html' : request.uri.path;
    final cleanPath = rawPath.replaceFirst(RegExp(r'^/+'), '');
    var file = File('${root.path}/$cleanPath');
    if (!file.existsSync()) {
      file = File('${root.path}/index.html');
    }

    final response = request.response;
    response.headers.set('Cross-Origin-Opener-Policy', 'same-origin');
    response.headers.set('Cross-Origin-Embedder-Policy', 'credentialless');
    response.headers.set('Content-Type', _contentType(file.path));
    await file.openRead().pipe(response);
  }
}

String _contentType(String path) {
  final lower = path.toLowerCase();
  if (lower.endsWith('.html')) return 'text/html; charset=utf-8';
  if (lower.endsWith('.js') || lower.endsWith('.mjs')) {
    return 'application/javascript; charset=utf-8';
  }
  if (lower.endsWith('.wasm')) return 'application/wasm';
  if (lower.endsWith('.css')) return 'text/css; charset=utf-8';
  if (lower.endsWith('.json')) return 'application/json; charset=utf-8';
  if (lower.endsWith('.png')) return 'image/png';
  if (lower.endsWith('.svg')) return 'image/svg+xml';
  if (lower.endsWith('.ico')) return 'image/x-icon';
  if (lower.endsWith('.ttf')) return 'font/ttf';
  if (lower.endsWith('.otf')) return 'font/otf';
  if (lower.endsWith('.woff2')) return 'font/woff2';
  return 'application/octet-stream';
}
