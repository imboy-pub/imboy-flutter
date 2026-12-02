import 'package:web/web.dart' as web;

/// U-FL-05：Web 升级闭环 = 刷新页面加载新构建（服务端静态资源随刷新更新）。
void reloadForWebUpgrade() {
  web.window.location.reload();
}
