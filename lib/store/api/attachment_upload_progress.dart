part of 'attachment_api.dart';

@visibleForTesting
class UploadProgressSession {
  UploadProgressSession(
    this.actor,
    this.generation,
    this.environment,
    this.requireSession,
  ) {
    if (_current) {
      owner = AppLoading.beginProgress();
      actor.addAuthListener(_onAuthChange);
    }
  }

  final UserRepoLocal actor;
  final int generation;
  final String environment;
  final void Function()? requireSession;
  Object? owner;

  bool get _current {
    if (!actor.isCurrentSession(generation) ||
        actor.isAuthTransitioning ||
        currentEnv != environment) {
      return false;
    }
    try {
      requireSession?.call();
      return true;
    } catch (_) {
      return false;
    }
  }

  void _onAuthChange() {
    final token = owner;
    if (token != null && !_current) {
      unawaited(AppLoading.dismissOwnedProgress(token));
    }
  }

  void update(int sent, int total) {
    final token = owner;
    if (token == null) return;
    if (!_current) {
      unawaited(AppLoading.dismissOwnedProgress(token));
    } else if (total > 0) {
      unawaited(
        AppLoading.showOwnedProgress(
          token,
          sent / total,
          status: t.common.uploading,
        ),
      );
    }
  }

  Future<void> dispose() {
    final token = owner;
    if (token == null) return Future.value();
    actor.removeAuthListener(_onAuthChange);
    return AppLoading.dismissOwnedProgress(token, animation: false);
  }
}

/// presign 请求注入 seam（默认走 [HttpClient]，测试可注入 fake）。
