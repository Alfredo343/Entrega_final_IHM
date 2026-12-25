import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

ApplicationWindow {
    id: ventana
    width: 1024
    height: 600
    minimumWidth: 1024
    minimumHeight: 600
    visible: true
    title: "Invernadero · Supervisión (prototipo)"
    color: Estilo.fondo

    Material.theme: Material.Light
    Material.primary: Estilo.primario
    Material.accent: Estilo.acento

    header: ToolBar {
        Material.foreground: "white"
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "←"
                visible: stack.depth > 1
                onClicked: stack.pop()
            }
            Label {
                text: stack.currentItem?.title ?? "Invernaderos"
                color: "white"
                font.pixelSize: Estilo.fuenteSubtitulo
                font.bold: true
                elide: Label.ElideRight
                Layout.fillWidth: true
                Layout.leftMargin: 12
            }
            ToolButton {
                id: btnAjustesHeader
                visible: Boolean(stack.currentItem && stack.currentItem.tieneAjustes)
                text: "⚙"
                font.pixelSize: 21
                Layout.rightMargin: 6
                ToolTip.visible: hovered
                ToolTip.text: (stack.currentItem && stack.currentItem.en) ? "Settings" : "Ajustes"
                onClicked: if (stack.currentItem && stack.currentItem.abrirAjustes) stack.currentItem.abrirAjustes()
            }
        }
    }

    StackView {
        id: stack
        anchors.fill: parent
        initialItem: Selector {}
    }
}