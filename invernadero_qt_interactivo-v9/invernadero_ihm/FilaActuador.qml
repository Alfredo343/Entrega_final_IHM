import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    property string nombre
    property string detalle
    property string textoOn: "En marcha"
    property string textoOff: "Parado"
    property bool activo: false

    implicitHeight: 58
    opacity: raiz.enabled ? 1.0 : 0.55

    RowLayout {
        anchors.fill: parent
        spacing: 12
        Rectangle {
            Layout.preferredWidth: 10
            Layout.preferredHeight: 10
            radius: 5
            color: raiz.activo ? Estilo.ok : "#B0BDB5"
            Behavior on color { ColorAnimation { duration: 150 } }
        }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; font.bold: true }
            Label { Layout.fillWidth: true; text: raiz.detalle; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        }
        Label {
            text: raiz.activo ? raiz.textoOn : raiz.textoOff
            color: raiz.activo ? Estilo.ok : Estilo.textoSuave
            font.pixelSize: Estilo.fuentePequena
            font.bold: raiz.activo
        }
        Switch {
            id: interruptor
            checked: raiz.activo
            enabled: raiz.enabled
            onToggled: raiz.activo = checked
            Behavior on position { NumberAnimation { duration: 140; easing.type: Easing.InOutQuad } }
        }
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: Estilo.borde
    }
}
