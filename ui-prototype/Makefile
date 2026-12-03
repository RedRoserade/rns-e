# Type descriptions of the Python QML singletons, for qmlls and qmllint.
# The app itself doesn't need them. Run `make` after changing a property,
# signal or slot.

OUT := build/qmltypes/Rnse

# Qt's own types, so the registrar knows what QObject is.
QT_CORE_TYPES = $(shell uv run python -c 'import PySide6, pathlib; print(next(pathlib.Path(PySide6.__path__[0]).glob("Qt/metatypes/qt6core*metatypes.json")))')

# Every file that declares a QML type.
SOURCES := src/rnse_ui/ui_state.py src/rnse_ui/app_config.py

.PHONY: qmltypes
qmltypes: $(OUT)/Rnse.qmltypes $(OUT)/qmldir

$(OUT)/Rnse.qmltypes: $(SOURCES) | $(OUT)
	uv run pyside6-metaobjectdump -o $(OUT)/metatypes.json $(SOURCES)
	uv run pyside6-qmltyperegistrar --generate-qmltypes $@ --import-name Rnse \
		--major-version 1 --minor-version 0 --foreign-types $(QT_CORE_TYPES) \
		-o $(OUT)/unused.cpp $(OUT)/metatypes.json

$(OUT)/qmldir: Makefile | $(OUT)
	printf 'module Rnse\ntypeinfo Rnse.qmltypes\n' > $@

$(OUT):
	mkdir -p $@
