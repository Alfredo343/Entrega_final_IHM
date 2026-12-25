import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: principal
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    property string title: en ? "Greenhouses · Supervision" : "Invernaderos · Supervisión"
    readonly property var pila: StackView.view

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        TabBar {
            id: pestanas
            Layout.fillWidth: true
            TabButton { text: principal.en ? "Summary" : "Resumen" }
            TabButton { text: principal.en ? "Greenhouses" : "Invernaderos" }
            TabButton { text: principal.en ? "Actuators" : "Actuadores" }
            TabButton { text: principal.en ? "Alarms" : "Alarmas" }
            TabButton { text: principal.en ? "Settings" : "Ajustes" }
        }

        SwipeView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: pestanas.currentIndex
            interactive: false

            ResumenView {
                onIrAZonas: pestanas.currentIndex = 1
                onIrAAlarmas: pestanas.currentIndex = 3
            }
            ZonasView { pila: principal.pila }
            ActuadoresView {}
            AlarmasView {}
            AjustesView {}
        }
    }
}
