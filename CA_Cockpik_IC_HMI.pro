QT += core gui quick qml quick3d

CONFIG += c++11

# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH +=

# Additional import path used to resolve QML modules just for Qt Quick Designer
QML_DESIGNER_IMPORT_PATH +=

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

TARGET = CA_Cockpik_IC_HMI

INCLUDEPATH += \
    src/ \
    src/win\

    DEFINES += WINDOWS
    HEADERS += \
        src/win/adasdatamodel.h \
        src/win/gaugedatamodel.h \
        src/win/statusdatamodel.h \
        src/win/telltaledatamodel.h \
        src/win/tripcomputerdatamodel.h \
        src/win/warningdatamodel.h \
        src/datamodel.h \
        src/fpslabel.h \

    SOURCES += \
        src/win/adasdatamodel.cpp \
        src/win/gaugedatamodel.cpp \
        src/win/statusdatamodel.cpp \
        src/win/telltaledatamodel.cpp \
        src/win/tripcomputerdatamodel.cpp \
        src/win/warningdatamodel.cpp \
        src/fpslabel.cpp \
        src/main.cpp

RESOURCES += CA_Cockpik_IC_HMI.qrc






