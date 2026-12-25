import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    property bool modoManual: false

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label { text: raiz.en ? "Actuator control" : "Control de actuadores"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
                Label {
                    text: raiz.modoManual
                          ? (raiz.en ? "MANUAL mode active · you can toggle each unit" : "Modo MANUAL activo · puedes conmutar cada equipo")
                          : (raiz.en ? "AUTO mode active · switch to Manual to unlock units" : "Modo AUTOMÁTICO activo · cambia a Manual para desbloquear los equipos")
                    color: raiz.modoManual ? Estilo.aviso : Estilo.textoSuave
                    font.pixelSize: Estilo.fuenteBase
                }
            }
            RadioButton {
                text: raiz.en ? "Automatic" : "Automático"
                checked: !raiz.modoManual
                onClicked: raiz.modoManual = false
            }
            RadioButton {
                text: "Manual"
                checked: raiz.modoManual
                onClicked: raiz.modoManual = true
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Estilo.separacion

            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: raiz.en ? "Greenhouse 1 · Tomato" : "Invernadero 1 · Tomate"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Main pump" : "Bomba principal"; detalle: raiz.en ? "Irrigation group" : "Grupo de riego"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Sector 2 valve" : "Válvula Sector 2"; detalle: raiz.en ? "Sector irrigation" : "Riego por sectores"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Roof vents" : "Ventanas cenitales"; detalle: raiz.en ? "Opening 40 %" : "Apertura 40 %"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Shade screens" : "Mallas de sombreo"; detalle: raiz.en ? "Sun protection" : "Protección solar"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: raiz.en ? "Greenhouse 2 · Pepper" : "Invernadero 2 · Pimiento"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Roof vents" : "Ventanas cenitales"; detalle: raiz.en ? "Closed (protection)" : "Cerradas (protección)"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Heating" : "Calefacción"; detalle: raiz.en ? "Frost protection" : "Protección helada"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Sector 1 valve" : "Válvula Sector 1"; detalle: raiz.en ? "Sector irrigation" : "Riego por sectores"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Shade screens" : "Mallas de sombreo"; detalle: raiz.en ? "Retracted" : "Recogidas"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: raiz.en ? "Greenhouse 3 · Tomato" : "Invernadero 3 · Tomate"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Main pump" : "Bomba principal"; detalle: raiz.en ? "Irrigation group" : "Grupo de riego"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Sector 1 valve" : "Válvula Sector 1"; detalle: raiz.en ? "Sector irrigation" : "Riego por sectores"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Roof vents" : "Ventanas cenitales"; detalle: raiz.en ? "Opening 30 %" : "Apertura 30 %"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: true }
                    FilaActuador { Layout.fillWidth: true; enabled: raiz.modoManual; nombre: raiz.en ? "Heating" : "Calefacción"; detalle: raiz.en ? "Off" : "Apagada"; textoOn: raiz.en ? "Running" : "En marcha"; textoOff: raiz.en ? "Stopped" : "Parado"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
}
