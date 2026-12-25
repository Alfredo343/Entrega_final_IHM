import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    signal irAZonas()
    signal irAAlarmas()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: raiz.en ? "Greenhouses summary" : "Resumen de los invernaderos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: raiz.en ? "General status of the 3 greenhouses (tomato and pepper)" : "Estado general de los 3 invernaderos (tomate y pimiento)"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Estilo.separacion
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Avg. indoor temp." : "Tª interior media"; valor: "8.7"; unidad: "°C"; estado: Estilo.peligro }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Air humidity" : "Humedad aire"; valor: "67"; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Soil humidity" : "Humedad suelo"; valor: "42"; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Radiation" : "Radiación"; valor: "85"; unidad: "W/m²" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Outdoor temp." : "Tª exterior"; valor: "9.8"; unidad: "°C" }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Estilo.separacion

            Tarjeta {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 3
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 8
                    Label { text: raiz.en ? "Greenhouses" : "Invernaderos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaZona { Layout.fillWidth: true; nombre: raiz.en ? "Greenhouse 1 · Tomato" : "Invernadero 1 · Tomate"; detalle: raiz.en ? "12.4 °C · humidity 63 %" : "12.4 °C · humedad 63 %"; estado: "Normal"; colorEstado: Estilo.ok; onPulsado: raiz.irAZonas() }
                    FilaZona { Layout.fillWidth: true; nombre: raiz.en ? "Greenhouse 2 · Pepper" : "Invernadero 2 · Pimiento"; detalle: raiz.en ? "1.8 °C · humidity 78 %" : "1.8 °C · humedad 78 %"; estado: raiz.en ? "Critical frost" : "Helada crítica"; colorEstado: Estilo.peligro; onPulsado: raiz.irAZonas() }
                    FilaZona { Layout.fillWidth: true; nombre: raiz.en ? "Greenhouse 3 · Tomato" : "Invernadero 3 · Tomate"; detalle: raiz.en ? "11.9 °C · humidity 60 %" : "11.9 °C · humedad 60 %"; estado: "Normal"; colorEstado: Estilo.ok; onPulsado: raiz.irAZonas() }
                    Item { Layout.fillHeight: true }
                    Button { text: raiz.en ? "View all greenhouses" : "Ver todos los invernaderos"; flat: true; Material.foreground: Estilo.primario; onClicked: raiz.irAZonas() }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                spacing: Estilo.separacion

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: raiz.en ? "Active alarms" : "Alarmas activas"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        FilaAlarma { Layout.fillWidth: true; mostrarBoton: false; severidad: Estilo.peligro; titulo: raiz.en ? "Frost in Greenhouse 2" : "Helada en Invernadero 2"; detalle: raiz.en ? "GH 2 · 1.8 °C (threshold 2 °C)" : "Inv. 2 · 1.8 °C (umbral 2 °C)"; hora: "03:12" }
                        FilaAlarma { Layout.fillWidth: true; mostrarBoton: false; severidad: Estilo.aviso; titulo: raiz.en ? "Sensor offline" : "Sensor sin datos"; detalle: raiz.en ? "GH 3 · Soil humidity S1" : "Inv. 3 · Humedad suelo S1"; hora: "03:20" }
                        Item { Layout.fillHeight: true }
                        Button { text: raiz.en ? "Go to alarms" : "Ir a alarmas"; flat: true; Material.foreground: Estilo.primario; onClicked: raiz.irAAlarmas() }
                    }
                }
                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: raiz.en ? "Running actuators" : "Actuadores en marcha"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        Label { text: raiz.en ? "Main pump · GH 1" : "Bomba principal · Inv. 1"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Label { text: raiz.en ? "Roof vents · GH 2" : "Ventanas cenitales · Inv. 2"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Label { text: raiz.en ? "Heating · GH 2" : "Calefacción · Inv. 2"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }
    }
}
