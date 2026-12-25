import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"
Item {
    id: raiz
    property string title: "Seleccion de interfaz"
    ColumnLayout {
        anchors.centerIn: parent
        width: 580
        spacing: 20
        Label { text: "Invernadero | Seleccion de interfaz"; font.pixelSize: 28; font.bold: true; color: Estilo.texto }
        Label { text: "Selecciona el puesto de trabajo"; color: Estilo.textoSuave }
        Button { Layout.fillWidth: true; Layout.preferredHeight: 72; text: "Ordenador - Supervision"; onClicked: raiz.StackView.view.push("qrc:/Principal.qml") }
        Button { Layout.fillWidth: true; Layout.preferredHeight: 72; text: "Operario - Panel tactil"; onClicked: raiz.StackView.view.push("qrc:/Operario.qml") }
    }
}
