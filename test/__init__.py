# Python package marker for the repository ``test`` tree.
#
# Without this file CPython's stdlib ``test`` package (installed as part of
# the standard library) shadows the repo's namespace package, and module
# paths such as ``test.tooling.test_flyer_chat_hosted_contract`` fail with
# ``ModuleNotFoundError: No module named 'test.tooling'``. As a regular
# package found first on sys.path (cwd), the repo tree now wins.
#
# Dart/Flutter tooling ignores this file entirely (``flutter test`` only
# loads ``*_test.dart``), so it is inert for the Flutter test suite.
