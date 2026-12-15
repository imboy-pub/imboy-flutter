#!/bin/bash
# ImBoy Web 生产构建脚本

if [ "$#" -ne 0 ]; then
  echo 'Unsupported Web production build arguments.' >&2
  exit 64
fi
cd "$(dirname "$0")/.." || exit 1
python3 scripts/check_web_delivery_config.py || exit $?
test -s web/pkg/vodozemac_bindings_dart.js
test -s web/pkg/vodozemac_bindings_dart_bg.wasm
echo "🔨 构建 ImBoy Web 应用（生产版本）..."
flutter build web --release --no-tree-shake-icons --no-web-resources-cdn

if [ $? -eq 0 ]; then
  echo "✅ 构建成功！输出目录: build/web"
  echo ""
  echo "📦 预览构建结果："
  echo "   cd build/web && python3 -m http.server 9820"
  echo "   然后访问: http://localhost:9820"
else
  echo "❌ 构建失败"
  exit 1
fi
