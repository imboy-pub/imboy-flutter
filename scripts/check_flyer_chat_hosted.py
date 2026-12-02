#!/usr/bin/env python3
"""Flyer Chat hosted-dependency contract checker (A02 / FCH-20261130-V3).

Verifies that the Flyer Chat UI stack is resolved from pub.dev hosted
packages and that the local vendor copies are fully retired:

  1. The 8 hosted targets are pinned to exact versions with
     ``source: hosted`` and a recorded archive ``sha256`` (pubspec.lock).
  2. ``dependency_overrides`` carries no Flyer Chat path override.
  3. The 3 removed packages (audio / video / location) are absent from
     pubspec.yaml declarations, overrides and pubspec.lock.
  4. The 11 Flyer vendor directories under ``plugin/flutter_ui_vendor/``
     are gone, and so are the 12 migrated Flutter UI vendor directories
     (8 now resolve from pub.dev, 4 from the gitee ``leeyi`` forks).
  5. No ``package:flyer_chat_{audio,video,location}_message/...``
     import/export/part remains in lib/ test/ integration_test/.
  6. No unrelated dependency drifted compared to the base pubspec.lock
     (only the 8 hosted targets, the 12 migrated UI packages and the 3
     removed packages may differ).
  7. The two picker forks and their shared type base
     (``wechat_picker_library``) resolve from the same fork and ref, and the
     base is never left on a bare ``any`` constraint (see
     ``check_picker_fork_coherence``).

Usage:
    python3 scripts/check_flyer_chat_hosted.py [--root DIR]
        [--base-ref GIT-REF | --base-lock FILE] [--json]

Exit code 0 = contract satisfied; 1 = violations found (printed in a
structured list); 2 = usage/environment error.

NOTE: on integration branches where the A2/A3 message-builder work has
not landed yet, check 5 legitimately reports the surviving audio/video/
location imports. That is expected intermediate state; the full-green
gate runs on the integrated tree (A0/A07).
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

# 8 hosted targets -> exact pinned version (pubspec.yaml dependencies +
# pubspec.lock resolution must both match).
HOSTED_TARGETS = {
    "flutter_chat_core": "2.9.1",
    "flutter_chat_ui": "2.12.0",
    "cross_cache": "1.1.1",
    "flyer_chat_file_message": "2.4.1",
    "flyer_chat_image_message": "2.3.1",
    "flyer_chat_system_message": "2.2.1",
    "flyer_chat_text_message": "2.6.1",
    "flyer_chat_text_stream_message": "2.3.1",
}

# Removed entirely: audio/video/location are carried by IMBoy-owned
# message builders (message_audio_builder / message_video_builder /
# message_location_builder).
REMOVED_PACKAGES = (
    "flyer_chat_audio_message",
    "flyer_chat_video_message",
    "flyer_chat_location_message",
)

FLYER_VENDOR_DIRS = (
    "cross_cache",
    "flutter_chat_core",
    "flutter_chat_ui",
    "flyer_chat_audio_message",
    "flyer_chat_file_message",
    "flyer_chat_image_message",
    "flyer_chat_location_message",
    "flyer_chat_system_message",
    "flyer_chat_text_message",
    "flyer_chat_text_stream_message",
    "flyer_chat_video_message",
)

# 12 个 Flutter UI 第三方包在 2026-12-01 完成迁移（见
# docs/dependencies/flutter-ui-migration.md）：本地打过补丁的
# plugin/flutter_ui_vendor/ 副本全部退役。其中 8 个直接吃 pub.dev hosted
# 最新稳定版，4 个到 imboy-tripartite-deps 的 fork（分支 leeyi）——3 个是为
# 保住 vendor 补丁里的真缺陷修复（await 后 mounted 守卫等），第 4 个
# wechat_picker_library 是 picker 的类型基座（ThemeData 扩展、PickerPageRoute
# 等），必须与 picker 同源同迁，且版本解算要求它与 git 依赖同源。
UI_VENDOR_HOSTED = {
    "emoji_picker_flutter": "^4.5.4",
    "extended_image": "^10.1.0",
    "flutter_easyloading": "^4.0.2",
    "flutter_markdown_plus": "^1.0.12",
    "flutter_rating_bar": "^4.0.1",
    "flutter_slidable": "^5.2.0",
    "highlight_text": "^1.8.0",
    "intl_phone_number_input": "^0.7.5",
}

UI_VENDOR_GIT = {
    "feedback":
        "https://gitee.com/imboy-tripartite-deps/feedback.git",
    "wechat_assets_picker":
        "https://gitee.com/imboy-tripartite-deps/flutter_wechat_assets_picker.git",
    "wechat_camera_picker":
        "https://gitee.com/imboy-tripartite-deps/flutter_wechat_camera_picker.git",
    "wechat_picker_library":
        "https://gitee.com/imboy-tripartite-deps/flutter_wechat_picker_library.git",
}

UI_VENDOR_GIT_REF = "leeyi"

# 相机 / 相册 fork 的「类型基座」：wechat_picker_library 提供 buildTheme()、
# PickerPageRoute 等公共类型。Flutter 3.50 把 ThemeData 分裂成两个同名不同源的
# 类 —— hosted 1.0.7 返回 package:flutter/material.dart 的，已迁 material_ui
# 的 fork 返回 material_ui 的。camera_picker.dart 里是直接
# `return buildTheme(...)`，两端来源/ref 不一致就编译失败（
# "A value of type 'ThemeData/*1*/' can't be returned from a function with
# return type 'ThemeData/*2*/'"）。因此 picker 走 fork 时基础库必须同源同 ref。
PICKER_FAMILY = ("wechat_assets_picker", "wechat_camera_picker")
PICKER_TYPE_BASE = "wechat_picker_library"

# Vendor packages retired by the 2026-12-01 migration: their directories must
# no longer exist under plugin/flutter_ui_vendor/.
RETIRED_VENDOR_DIRS = tuple(sorted(set(UI_VENDOR_HOSTED) | set(UI_VENDOR_GIT)))

VENDOR_ROOT = Path("plugin/flutter_ui_vendor")

# Directories scanned for forbidden imports of the removed packages.
IMPORT_SCAN_DIRS = ("lib", "test", "integration_test")

# Plan FCH-20261130-V3 §9: the formal audio/video render paths in ChatPage must
# be routed through IMBoy builders; the third-party message widgets must not
# reappear anywhere under lib/.
CHAT_PAGE_PATH = "lib/page/chat/chat/chat_page.dart"
CHAT_PAGE_REQUIRED_BUILDERS = (
    "chatUiAudioMessageBuilder",
    "chatUiVideoMessageBuilder",
)
LOCATION_BUILDER_PATH = "lib/component/chat/message_location_builder.dart"
LOCATION_PLUGIN_SYMBOL = "LocationMessageTypePlugin"
# Constructor/type usages only; comments are skipped by the scanner, and the
# package-import side is already covered by check_forbidden_imports.
_FORBIDDEN_WIDGET_RE = re.compile(
    r"\bFlyerChat(?:Audio|Video|Location)Message\b")

_FORBIDDEN_IMPORT_RE = re.compile(
    r"^\s*(?:import|export|part)\s+['\"]package:(%s)/" % "|".join(REMOVED_PACKAGES)
)
_SHA256_RE = re.compile(r"^[0-9a-f]{64}$")


class Violation(dict):
    """A single contract violation (dict with code/detail keys)."""

    def __init__(self, code: str, detail: str):
        super().__init__(code=code, detail=detail)


# ---------------------------------------------------------------------------
# Minimal, dependency-free parsers for pubspec.yaml / pubspec.lock.
# ---------------------------------------------------------------------------

def pubspec_sections(text: str) -> dict[str, dict[str, str]]:
    """Extract the flat ``key -> inline scalar`` entries of the top-level
    pubspec sections we care about (dependencies, dependency_overrides,
    dev_dependencies). Nested values map to ``"<nested>"``."""
    sections: dict[str, dict[str, str]] = {}
    current: str | None = None
    for raw in text.splitlines():
        line = raw.rstrip()
        if not line.strip() or line.strip().startswith("#"):
            continue
        indent = len(line) - len(line.lstrip(" "))
        stripped = line.strip()
        if indent == 0:
            current = stripped.split(":", 1)[0]
            sections.setdefault(current, {})
            continue
        if current not in ("dependencies", "dependency_overrides", "dev_dependencies"):
            continue
        if indent != 2 or ":" not in stripped:
            continue
        key, _, value = stripped.partition(":")
        value = value.strip()
        # Strip trailing YAML comments ("value  # note"), keeping values
        # that merely contain '#' without a preceding space (rare).
        value = re.sub(r"\s+#.*$", "", value)
        sections[current][key] = value if value else "<nested>"
    return sections


def parse_pubspec_lock(text: str) -> dict[str, dict[str, str]]:
    """Parse pubspec.lock into ``{package: {source, version, sha256, url,
    ref, resolved-ref, dependency}}``. Values are unquoted. Returns {} on
    malformed input. Git entries carry ``url``/``ref`` inside the
    description block; ``sha256`` exists only for hosted entries."""
    packages: dict[str, dict[str, str]] = {}
    current: str | None = None
    in_description = False
    for raw in text.splitlines():
        line = raw.rstrip()
        if not line.strip():
            continue
        m = re.match(r"^  ([A-Za-z0-9_]+):\s*$", line)
        if m:
            current = m.group(1)
            packages[current] = {}
            in_description = False
            continue
        if current is None:
            continue
        indent = len(line) - len(line.lstrip(" "))
        stripped = line.strip()
        if stripped == "description:":
            in_description = True
            continue
        if indent < 6:
            in_description = False
        if ":" not in stripped:
            continue
        key, _, value = stripped.partition(":")
        key = key.strip()
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "\"'":
            value = value[1:-1]
        if in_description and indent >= 6:
            if key in ("name", "sha256", "url", "ref", "resolved-ref"):
                packages[current][key] = value
        elif not in_description and indent == 4:
            if key in ("source", "version", "dependency"):
                packages[current][key] = value
            elif key == "description":
                in_description = True
    return packages


# ---------------------------------------------------------------------------
# Individual contract checks. Each returns a list of Violation.
# ---------------------------------------------------------------------------

def check_lock_hosted(lock: dict[str, dict[str, str]]) -> list[Violation]:
    out: list[Violation] = []
    for pkg, version in sorted(HOSTED_TARGETS.items()):
        entry = lock.get(pkg)
        if entry is None:
            out.append(Violation("LOCK-HOSTED-MISSING", f"{pkg}: absent from pubspec.lock"))
            continue
        if entry.get("source") != "hosted":
            out.append(Violation(
                "LOCK-HOSTED-SOURCE",
                f"{pkg}: source={entry.get('source')!r}, expected 'hosted'"))
        if entry.get("version") != version:
            out.append(Violation(
                "LOCK-HOSTED-VERSION",
                f"{pkg}: version={entry.get('version')!r}, expected exact {version!r}"))
        sha = entry.get("sha256", "")
        if not _SHA256_RE.match(sha):
            out.append(Violation(
                "LOCK-HOSTED-SHA256",
                f"{pkg}: sha256 missing or malformed ({sha[:16]!r}...)"))
        url = entry.get("url", "")
        if url and url.rstrip("/") != "https://pub.dev":
            out.append(Violation(
                "LOCK-HOSTED-URL",
                f"{pkg}: hosted url={url!r}, expected https://pub.dev"))
    return out


def check_no_overrides(sections: dict[str, dict[str, str]]) -> list[Violation]:
    out: list[Violation] = []
    overrides = sections.get("dependency_overrides", {})
    banned = set(HOSTED_TARGETS) | set(REMOVED_PACKAGES)
    for pkg in sorted(banned):
        if pkg in overrides:
            out.append(Violation(
                "OVERRIDE-PRESENT",
                f"dependency_overrides still declares {pkg} "
                f"({overrides[pkg]!r}); path overrides must be removed"))
    return out


def check_declared_dependencies(sections: dict[str, dict[str, str]]) -> list[Violation]:
    out: list[Violation] = []
    deps = sections.get("dependencies", {})
    for pkg, version in sorted(HOSTED_TARGETS.items()):
        got = deps.get(pkg)
        if got is None:
            out.append(Violation(
                "DECL-MISSING", f"dependencies does not declare {pkg}"))
        elif got != version:
            out.append(Violation(
                "DECL-NOT-EXACT",
                f"dependencies declares {pkg}: {got!r}, expected exact pin {version!r}"))
    for pkg in REMOVED_PACKAGES:
        if pkg in deps:
            out.append(Violation(
                "DECL-REMOVED-PRESENT",
                f"dependencies still declares removed package {pkg}"))
    return out


def check_removed_from_lock(lock: dict[str, dict[str, str]]) -> list[Violation]:
    out: list[Violation] = []
    for pkg in REMOVED_PACKAGES:
        if pkg in lock:
            out.append(Violation(
                "LOCK-REMOVED-PRESENT",
                f"{pkg} still resolves in pubspec.lock "
                f"(source={lock[pkg].get('source')!r})"))
    return out


def check_vendor_dirs(root: Path) -> list[Violation]:
    out: list[Violation] = []
    vendor_root = root / VENDOR_ROOT
    if not vendor_root.is_dir():
        # 全部退役后的终态：12 个 UI 包与 11 个 Flyer 包都已删除，目录本身
        # 也可以不存在。此处不再视为违约。
        return out
    present = {p.name for p in vendor_root.iterdir() if p.is_dir()}
    for d in FLYER_VENDOR_DIRS:
        if d in present:
            out.append(Violation(
                "VENDOR-DIR-PRESENT",
                f"vendor dir {VENDOR_ROOT / d} still exists; it must be deleted"))
    for d in RETIRED_VENDOR_DIRS:
        if d in present:
            out.append(Violation(
                "VENDOR-UI-DIR-PRESENT",
                f"vendor dir {VENDOR_ROOT / d} still exists; the 2026-12-01 "
                "migration retires it (see docs/dependencies/"
                "flutter-ui-migration.md)"))
    unknown = present - set(FLYER_VENDOR_DIRS) - set(RETIRED_VENDOR_DIRS)
    for d in sorted(unknown):
        out.append(Violation(
            "VENDOR-DIR-UNKNOWN",
            f"unrecognized vendor dir {VENDOR_ROOT / d}; contract lists only "
            "the 11 Flyer dirs and the 12 retired UI dirs"))
    return out


def _nested_block(text: str, pkg: str) -> str:
    """Return the indented YAML block of ``pkg:`` (any top-level section).

    ``pubspec_sections`` only records inline scalars, so git sources
    (``git:\\n  url: ...\\n  ref: ...``) collapse to ``<nested>``. This helper
    recovers the raw block so the gate can assert the URL and ref.
    """
    lines = text.splitlines()
    head = re.compile(r"^  %s:\s*$" % re.escape(pkg))
    for i, line in enumerate(lines):
        if not head.match(line):
            continue
        block: list[str] = []
        for follow in lines[i + 1:]:
            if follow.strip() and not follow.startswith("    "):
                break
            block.append(follow)
        return "\n".join(block)
    return ""


def check_ui_vendor_migration(root: Path) -> list[Violation]:
    """2026-12-01: the 12 UI packages must declare their new sources.

    8 hosted (pub.dev) with the documented constraint, 4 git (gitee fork,
    ``ref: leeyi``). Also asserts the resolved ``pubspec.lock`` agrees, so a
    stale lock cannot hide a leftover ``path:`` override.
    """
    out: list[Violation] = []
    pubspec_path = root / "pubspec.yaml"
    if not pubspec_path.is_file():
        return [Violation("PUBSPEC-MISSING", "pubspec.yaml not found")]
    text = pubspec_path.read_text(encoding="utf-8", errors="replace")
    sections = pubspec_sections(text)
    deps = sections.get("dependencies", {})
    overrides = sections.get("dependency_overrides", {})
    dev_deps = sections.get("dev_dependencies", {})
    lock = parse_pubspec_lock((root / "pubspec.lock").read_text(
        encoding="utf-8", errors="replace")) if (root / "pubspec.lock").is_file() else {}

    for pkg, constraint in sorted(UI_VENDOR_HOSTED.items()):
        # 声明位置三选一：直接依赖、overrides 精确块、或本仓惯例的 dev 段
        # 传递锁版（extended_image 无 lib/ 直引，一直在 dev_dependencies）。
        declared = deps.get(pkg) or overrides.get(pkg) or dev_deps.get(pkg)
        if declared is None:
            out.append(Violation(
                "UI-DECL-MISSING",
                f"no declaration for {pkg} in dependencies / "
                f"dependency_overrides / dev_dependencies "
                f"(expected hosted {constraint})"))
        elif declared != constraint:
            out.append(Violation(
                "UI-DECL-MISMATCH",
                f"declaration for {pkg} is {declared!r}, expected hosted "
                f"constraint {constraint!r}"))
        entry = lock.get(pkg)
        if entry is not None and entry.get("source") != "hosted":
            out.append(Violation(
                "UI-LOCK-NOT-HOSTED",
                f"{pkg}: pubspec.lock source={entry.get('source')!r}, "
                "expected 'hosted'"))

    for pkg, url in sorted(UI_VENDOR_GIT.items()):
        block = _nested_block(text, pkg)
        if not block:
            out.append(Violation(
                "UI-GIT-MISSING",
                f"{pkg} has no nested declaration; expected git {url} "
                f"(ref {UI_VENDOR_GIT_REF})"))
        else:
            if url not in block:
                out.append(Violation(
                    "UI-GIT-URL",
                    f"{pkg}: git url missing/mismatched, expected {url}"))
            if not re.search(r"^\s+ref:\s*%s\s*$" % re.escape(UI_VENDOR_GIT_REF),
                             block, re.M):
                out.append(Violation(
                    "UI-GIT-REF",
                    f"{pkg}: git ref must be {UI_VENDOR_GIT_REF!r}"))
        entry = lock.get(pkg)
        if entry is not None and entry.get("source") != "git":
            out.append(Violation(
                "UI-LOCK-NOT-GIT",
                f"{pkg}: pubspec.lock source={entry.get('source')!r}, "
                "expected 'git'"))

    for pkg in RETIRED_VENDOR_DIRS:
        if "path:" in _nested_block(text, pkg):
            out.append(Violation(
                "UI-PATH-OVERRIDE",
                f"{pkg}: declaration still resolves to a local path"))
    return out


def check_picker_fork_coherence(root: Path) -> list[Violation]:
    """The picker forks and their type base must resolve from one source.

    ``check_ui_vendor_migration`` already asserts that every one of the 4 git
    packages declares the documented url + ref and locks to ``source: git``.
    What it cannot see is *why* the base has to move with them, and two ways the
    coupling still breaks silently:

    * the base keeps a bare constraint (``wechat_picker_library: any``) while its
      git block disappears — ``any`` resolves to pub.dev hosted 1.0.7, whose
      ``buildTheme()`` returns ``flutter/material.dart``'s ``ThemeData``, and
      ``camera_picker.dart`` no longer compiles. A stale ``pubspec.lock`` (still
      ``source: git``) hides this from every existing check;
    * the lock's git *url/ref* points somewhere else (another fork, another
      ref), which is the same type mismatch with a different symptom.

    Overlap note: a missing base declaration is also reported by
    ``check_ui_vendor_migration`` as ``UI-GIT-MISSING`` (declaration does not
    match the documented contract). The ``UI-PICKER-BASE-*`` codes here explain
    the compile failure, so both appearing together is intentional.
    """
    out: list[Violation] = []
    pubspec_path = root / "pubspec.yaml"
    if not pubspec_path.is_file():
        return [Violation("PUBSPEC-MISSING", "pubspec.yaml not found")]
    text = pubspec_path.read_text(encoding="utf-8", errors="replace")
    sections = pubspec_sections(text)
    deps = sections.get("dependencies", {})
    overrides = sections.get("dependency_overrides", {})
    lock_path = root / "pubspec.lock"
    lock = parse_pubspec_lock(lock_path.read_text(
        encoding="utf-8", errors="replace")) if lock_path.is_file() else {}

    expected_base_url = UI_VENDOR_GIT[PICKER_TYPE_BASE]

    # (1) 声明层：基础库没有任何 git 块 ⇒ 来源被拉回 pub.dev（裸约束 `any`
    #     也好、完全没声明只靠 picker 传递引入也好，结果一样）。
    base_block = _nested_block(text, PICKER_TYPE_BASE)
    if not base_block:
        declared = deps.get(PICKER_TYPE_BASE) or overrides.get(PICKER_TYPE_BASE)
        how = (f"{declared!r} is declared but no git block pins its source"
               if declared else
               "it is not declared at all, so it is only pulled in transitively")
        out.append(Violation(
            "UI-PICKER-BASE-FLOATING",
            f"{PICKER_TYPE_BASE}: {how}; it resolves to pub.dev hosted 1.0.7 "
            f"(legacy ThemeData) while {PICKER_FAMILY[1]} is the material_ui "
            f"fork, so camera_picker.dart fails to compile. Declare it as git "
            f"{expected_base_url} (ref {UI_VENDOR_GIT_REF}) in "
            f"dependency_overrides"))

    # (2) lock 层：来源 url / ref 必须与 picker 完全一致。
    for pkg in PICKER_FAMILY + (PICKER_TYPE_BASE,):
        entry = lock.get(pkg)
        if entry is None or entry.get("source") != "git":
            # 非 git 来源已由 UI-LOCK-NOT-GIT 报出，这里不重复。
            continue
        expected_url = UI_VENDOR_GIT[pkg]
        got_url = entry.get("url", "")
        if got_url.rstrip("/") != expected_url.rstrip("/"):
            out.append(Violation(
                "UI-PICKER-FAMILY-URL",
                f"{pkg}: pubspec.lock resolves git url={got_url!r}, expected "
                f"{expected_url!r}; the picker forks and their type base must be "
                "the same fork, otherwise the ThemeData types do not match"))
        got_ref = entry.get("ref", "")
        if got_ref != UI_VENDOR_GIT_REF:
            out.append(Violation(
                "UI-PICKER-FAMILY-REF",
                f"{pkg}: pubspec.lock resolves git ref={got_ref!r}, expected "
                f"{UI_VENDOR_GIT_REF!r}; a fork ref without the material_ui "
                "migration reintroduces the ThemeData type split"))
    return out


def check_forbidden_imports(root: Path) -> list[Violation]:
    out: list[Violation] = []
    for scan_dir in IMPORT_SCAN_DIRS:
        base = root / scan_dir
        if not base.is_dir():
            continue
        for path in sorted(base.rglob("*.dart")):
            try:
                lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
            except OSError as exc:
                out.append(Violation(
                    "IMPORT-SCAN-IO", f"{path.relative_to(root)}: unreadable ({exc})"))
                continue
            for lineno, line in enumerate(lines, 1):
                m = _FORBIDDEN_IMPORT_RE.match(line)
                if m:
                    out.append(Violation(
                        "REMOVED-PACKAGE-IMPORT",
                        f"{path.relative_to(root)}:{lineno}: {line.strip()}"))
    return out


def check_builder_wiring(root: Path) -> list[Violation]:
    """Plan §9: ChatPage formal audio/video paths use IMBoy builders and the
    removed third-party message widgets stay out of ``lib/``."""
    out: list[Violation] = []

    chat_page = root / CHAT_PAGE_PATH
    if not chat_page.is_file():
        out.append(Violation(
            "WIRING-FILE-MISSING",
            f"{CHAT_PAGE_PATH} not found; cannot verify IMBoy builder ownership"))
    else:
        raw_lines = chat_page.read_text(
            encoding="utf-8", errors="replace").splitlines()
        code_text = "\n".join(_code_only_lines(raw_lines))
        for builder in CHAT_PAGE_REQUIRED_BUILDERS:
            if builder not in code_text:
                out.append(Violation(
                    "WIRING-NOT-IMBOY-BUILDER",
                    f"{CHAT_PAGE_PATH} does not route the formal path through "
                    f"{builder}"))
        out.extend(_forbidden_widget_hits(root, CHAT_PAGE_PATH))

    location = root / LOCATION_BUILDER_PATH
    if not location.is_file():
        out.append(Violation(
            "WIRING-FILE-MISSING", f"{LOCATION_BUILDER_PATH} not found"))
    else:
        loc_code = "\n".join(_code_only_lines(
            location.read_text(
                encoding="utf-8", errors="replace").splitlines()))
        if LOCATION_PLUGIN_SYMBOL not in loc_code:
            out.append(Violation(
                "LOCATION-PLUGIN-MISSING",
                f"{LOCATION_BUILDER_PATH} lost {LOCATION_PLUGIN_SYMBOL}"))

    lib_root = root / "lib"
    if lib_root.is_dir():
        for path in sorted(lib_root.rglob("*.dart")):
            rel = path.relative_to(root)
            if str(rel) == CHAT_PAGE_PATH:
                continue  # already scanned above
            out.extend(_forbidden_widget_hits(root, str(rel)))
    return out


def _code_only_lines(lines: list[str]) -> list[str]:
    """Strip Dart comments (``//`` to end of line and ``/* ... */`` blocks)
    so retired widget names mentioned only in comments never trip the gate.
    Quote states are tracked per line; slashes inside string literals (URLs)
    are preserved."""
    out: list[str] = []
    in_block = False
    for line in lines:
        buf: list[str] = []
        i = 0
        quote: str | None = None
        escaped = False
        while i < len(line):
            ch = line[i]
            if in_block:
                if line.startswith("*/", i):
                    in_block = False
                    i += 2
                else:
                    i += 1
                continue
            if quote is not None:
                buf.append(ch)
                if escaped:
                    escaped = False
                elif ch == "\\":
                    escaped = True
                elif ch == quote:
                    quote = None
                i += 1
                continue
            if line.startswith("//", i):
                break
            if line.startswith("/*", i):
                in_block = True
                i += 2
                continue
            if ch in ("'", '"'):
                quote = ch
            buf.append(ch)
            i += 1
        out.append("".join(buf))
    return out


def _forbidden_widget_hits(root: Path, rel: str) -> list[Violation]:
    out: list[Violation] = []
    path = root / rel
    if not path.is_file():
        return out
    try:
        raw_lines = path.read_text(
            encoding="utf-8", errors="replace").splitlines()
    except OSError:
        return out
    for lineno, line in enumerate(_code_only_lines(raw_lines), 1):
        stripped = line.strip()
        if stripped.startswith("//"):
            continue  # line comments may legitimately name the retired widgets
        m = _FORBIDDEN_WIDGET_RE.search(line)
        if m:
            out.append(Violation(
                "THIRD-PARTY-MEDIA-WIDGET",
                f"{rel}:{lineno}: {m.group(0)} used; IMBoy builders must own "
                "audio/video/location rendering"))
    return out


def check_lock_drift(base_lock: dict[str, dict[str, str]],
                     new_lock: dict[str, dict[str, str]]) -> list[Violation]:
    """Compare dependency sets; only the 8 Flyer hosted targets and the 12
    migrated UI packages may change (version/source/sha), and only the 3
    removed packages may disappear."""
    out: list[Violation] = []
    allowed_changed = set(HOSTED_TARGETS) | set(RETIRED_VENDOR_DIRS)
    allowed_removed = set(REMOVED_PACKAGES)

    def fingerprint(entry: dict[str, str]) -> tuple:
        return (entry.get("source"), entry.get("version"), entry.get("sha256"))

    added = sorted(set(new_lock) - set(base_lock))
    for pkg in added:
        if pkg not in allowed_changed:
            out.append(Violation(
                "DRIFT-ADDED", f"unexpected new dependency in lock: {pkg} "
                f"({new_lock[pkg].get('version')!r})"))
    removed = sorted(set(base_lock) - set(new_lock))
    for pkg in removed:
        if pkg not in allowed_removed:
            out.append(Violation(
                "DRIFT-REMOVED", f"unexpected dependency removed from lock: {pkg} "
                f"(was {base_lock[pkg].get('version')!r})"))
    for pkg in sorted(set(base_lock) & set(new_lock)):
        if fingerprint(base_lock[pkg]) != fingerprint(new_lock[pkg]):
            if pkg not in allowed_changed:
                out.append(Violation(
                    "DRIFT-CHANGED",
                    f"unexpected dependency change for {pkg}: "
                    f"{base_lock[pkg].get('source')}/{base_lock[pkg].get('version')} -> "
                    f"{new_lock[pkg].get('source')}/{new_lock[pkg].get('version')}"))
    return out


# ---------------------------------------------------------------------------
# Orchestration
# ---------------------------------------------------------------------------

def resolve_base_lock(root: Path, base_ref: str | None,
                      base_lock_file: str | None) -> tuple[str | None, str]:
    """Return (base lock text or None, human-readable origin)."""
    if base_lock_file:
        return Path(base_lock_file).read_text(encoding="utf-8"), f"--base-lock {base_lock_file}"
    if base_ref:
        text = subprocess.run(
            ["git", "show", f"{base_ref}:pubspec.lock"], cwd=root,
            capture_output=True, text=True, check=False).stdout
        return (text or None), f"--base-ref {base_ref}"
    # Auto: merge-base of HEAD and main; fall back to HEAD~1.
    for args in (["git", "merge-base", "HEAD", "main"], ["git", "rev-parse", "HEAD~1"]):
        proc = subprocess.run(args, cwd=root, capture_output=True, text=True, check=False)
        if proc.returncode == 0 and proc.stdout.strip():
            ref = proc.stdout.strip()
            proc = subprocess.run(
                ["git", "show", f"{ref}:pubspec.lock"], cwd=root,
                capture_output=True, text=True, check=False)
            if proc.returncode == 0 and proc.stdout.strip():
                return proc.stdout, f"git show {ref}:pubspec.lock"
    return None, "unavailable"


def run_checks(root: Path, base_lock_text: str | None = None,
               *, check_drift: bool = True) -> list[Violation]:
    """Run every contract check; ``base_lock_text`` may be pre-supplied
    (used by the unittest fixtures). Returns the violation list."""
    violations: list[Violation] = []

    pubspec_path = root / "pubspec.yaml"
    lock_path = root / "pubspec.lock"
    if not pubspec_path.is_file() or not lock_path.is_file():
        return [Violation("TREE-INCOMPLETE",
                          f"{root} lacks pubspec.yaml/pubspec.lock")]

    sections = pubspec_sections(pubspec_path.read_text(encoding="utf-8"))
    lock = parse_pubspec_lock(lock_path.read_text(encoding="utf-8"))

    violations += check_lock_hosted(lock)
    violations += check_no_overrides(sections)
    violations += check_declared_dependencies(sections)
    violations += check_removed_from_lock(lock)
    violations += check_vendor_dirs(root)
    violations += check_ui_vendor_migration(root)
    violations += check_picker_fork_coherence(root)
    violations += check_forbidden_imports(root)
    violations += check_builder_wiring(root)

    if check_drift and base_lock_text is None:
        base_lock_text, _origin = resolve_base_lock(root, None, None)
    if check_drift and base_lock_text:
        violations += check_lock_drift(
            parse_pubspec_lock(base_lock_text), lock)
    # A missing base lock only skips the drift check (fixture trees); the
    # caller sees a note on stdout but it is not a contract violation.
    return violations


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", default=None,
                        help="repository root (default: repo containing this script)")
    parser.add_argument("--base-ref", default=None,
                        help="git ref to read the base pubspec.lock from")
    parser.add_argument("--base-lock", default=None,
                        help="path to a base pubspec.lock file")
    parser.add_argument("--contract-only", action="store_true",
                        help="check the current Hosted contract without migration-only lock drift")
    parser.add_argument("--json", action="store_true",
                        help="emit violations as JSON")
    args = parser.parse_args(argv)

    if args.base_ref and args.base_lock:
        parser.error("--base-ref and --base-lock are mutually exclusive")

    root = Path(args.root).resolve() if args.root else Path(__file__).resolve().parents[1]
    if args.contract_only and (args.base_ref or args.base_lock):
        parser.error("--contract-only cannot be combined with a base lock")
    base_lock_text, origin = (None, "contract-only") if args.contract_only else resolve_base_lock(
        root, args.base_ref, args.base_lock)

    violations = run_checks(root, base_lock_text, check_drift=not args.contract_only)

    print(f"check_flyer_chat_hosted: root={root}")
    print(f"base pubspec.lock origin: {origin}")
    if not violations:
        print("OK: flyer chat hosted contract satisfied "
              f"({len(HOSTED_TARGETS)} hosted pins, "
              f"{len(REMOVED_PACKAGES)} packages removed, "
              f"{len(FLYER_VENDOR_DIRS)} Flyer vendor dirs retired, "
              f"{len(UI_VENDOR_HOSTED)} UI packages on pub.dev + "
              f"{len(UI_VENDOR_GIT)} on gitee forks, "
              f"picker forks share {PICKER_TYPE_BASE}@{UI_VENDOR_GIT_REF})")
        return 0

    print(f"VIOLATIONS: {len(violations)}")
    if args.json:
        print(json.dumps(violations, indent=2))
    else:
        by_code: dict[str, list[str]] = {}
        for v in violations:
            by_code.setdefault(v["code"], []).append(v["detail"])
        for code in sorted(by_code):
            print(f"[{code}] x{len(by_code[code])}")
            for detail in by_code[code]:
                print(f"  - {detail}")
    return 1


if __name__ == "__main__":
    sys.exit(main())
