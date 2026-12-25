import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/generated/serverpod.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(
    args,
    // Cloud may omit the optional web server section for API-only projects.
    configOverride: (config) {
      if (config.webServer != null || config.runMode != 'production') {
        return config;
      }
      return config.copyWith(
        webServer: ServerConfig(
          port: 8082,
          publicHost: 'pulsearena.serverpod.space',
          publicPort: 443,
          publicScheme: 'https',
        ),
      );
    },
  );

  final flutterApp = Directory('web/app');
  if (pod.config.webServer != null && File('web/app/index.html').existsSync()) {
    pod.webServer.addRoute(FlutterRoute(flutterApp, enableWasmHeaders: false));
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();
}
