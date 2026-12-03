"""
Start-up settings, exposed to QML as the `AppConfig` singleton (`import Rnse`).

`__main__.py` fills them in before any QML loads; they don't change after that.
"""

from PySide6.QtCore import Property, QObject
from PySide6.QtQml import QmlElement, QmlSingleton

QML_IMPORT_NAME = "Rnse"
QML_IMPORT_MAJOR_VERSION = 1


@QmlElement
@QmlSingleton
class AppConfig(QObject):
    def __init__(self, parent: QObject | None = None) -> None:
        super().__init__(parent)
        self.use_fullscreen = False
        self.use_audi_sans = False

    @Property(bool, constant=True)
    def fullscreen(self) -> bool:
        return self.use_fullscreen

    @Property(bool, constant=True)
    def audiSans(self) -> bool:
        return self.use_audi_sans
