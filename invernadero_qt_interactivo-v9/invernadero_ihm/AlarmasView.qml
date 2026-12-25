import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    property bool al1Activa: true
    property bool al2Activa: true
    readonly property int totalActivas: (al1Activa ? 1 : 0) + (al2Activa ? 1 : 0)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: raiz.en ? "Alarms" : "Alarmas"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: raiz.en ? "Active alarms and greenhouse event history" : "Activas e histórico de eventos de los invernaderos"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
        }

        RowLayout {
            Layout.fillWidth: true
            TabBar {
                id: tabsAlarmas
                Layout.preferredWidth: 300
                TabButton { text: (raiz.en ? "Active (" : "Activas (") + raiz.totalActivas + ")" }
                TabButton { text: raiz.en ? "History & events" : "Histórico y eventos" }
            }
            Item { Layout.fillWidth: true }
            Button {
                text: raiz.en ? "Acknowledge all" : "Reconocer todas"
                enabled: raiz.totalActivas > 0
                Material.background: Estilo.primario
                Material.foreground: "white"
                onClicked: {
                    raiz.al1Activa = false
                    raiz.al2Activa = false
                }
            }
        }

        Tarjeta {
            Layout.fillWidth: true
            Layout.fillHeight: true
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 0
                FilaAlarma {
                    Layout.fillWidth: true
                    visible: tabsAlarmas.currentIndex === 1 || raiz.al1Activa
                    activa: raiz.al1Activa
                    severidad: Estilo.peligro
                    titulo: raiz.en ? "Frost in Greenhouse 2" : "Helada en Invernadero 2"
                    detalle: raiz.al1Activa
                             ? (raiz.en ? "GH 2 · 1.8 °C (threshold 2 °C) · Active" : "Inv. 2 · 1.8 °C (umbral 2 °C) · Activa")
                             : (raiz.en ? "GH 2 · 1.8 °C (threshold 2 °C) · Acknowledged" : "Inv. 2 · 1.8 °C (umbral 2 °C) · Reconocida")
                    hora: "03:12"
                    onReconocida: raiz.al1Activa = false
                }
                FilaAlarma {
                    Layout.fillWidth: true
                    visible: tabsAlarmas.currentIndex === 1 || raiz.al2Activa
                    activa: raiz.al2Activa
                    severidad: Estilo.aviso
                    titulo: raiz.en ? "Sensor offline" : "Sensor sin datos"
                    detalle: raiz.en ? "GH 3 · Soil humidity S1 (dimmed value)" : "Inv. 3 · Humedad suelo S1 (valor atenuado)"
                    hora: "03:20"
                    onReconocida: raiz.al2Activa = false
                }
                FilaAlarma {
                    Layout.fillWidth: true
                    visible: tabsAlarmas.currentIndex === 1
                    activa: false
                    severidad: Estilo.aviso
                    titulo: raiz.en ? "Vents in manual" : "Ventanas en manual"
                    detalle: raiz.en ? "GH 1 · 35 min in manual mode" : "Inv. 1 · 35 min en modo manual"
                    hora: "03:21"
                }
                FilaAlarma {
                    Layout.fillWidth: true
                    visible: tabsAlarmas.currentIndex === 1
                    activa: false
                    severidad: Estilo.peligro
                    titulo: raiz.en ? "No connection to facility" : "Sin conexión con la instalación"
                    detalle: raiz.en ? "AL-06 · communication restored" : "AL-06 · comunicación restablecida"
                    hora: "06:31"
                }
                Label {
                    visible: tabsAlarmas.currentIndex === 0 && raiz.totalActivas === 0
                    text: raiz.en ? "No active alarms." : "No hay alarmas activas."
                    color: Estilo.textoSuave
                    font.pixelSize: Estilo.fuenteBase
                    Layout.topMargin: 16
                }
                Item { Layout.fillHeight: true }
            }
        }
    }
}
