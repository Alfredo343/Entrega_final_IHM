import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    property bool guardadoVisible: false

    Timer {
        id: timerGuardado
        interval: 2500
        onTriggered: raiz.guardadoVisible = false
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: raiz.en ? "Settings" : "Ajustes"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: raiz.en ? "Frost thresholds, alerts and language" : "Umbrales de helada, avisos e idioma"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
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
                    spacing: 12
                    Label { text: raiz.en ? "Frost thresholds" : "Umbrales de helada"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }

                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: raiz.en ? "Preventive frost warning (°C)" : "Aviso preventivo de helada (°C)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { id: spinPreventivo; from: 0; to: 15; value: 5; editable: true }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: raiz.en ? "Critical frost (°C)" : "Helada crítica (°C)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { id: spinCritica; from: -5; to: 10; value: 2; editable: true }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: raiz.en ? "Minimum soil humidity (%)" : "Humedad del suelo mínima (%)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { id: spinHumedad; from: 10; to: 80; value: 35; editable: true }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: raiz.en ? "Spoken alert volume" : "Volumen aviso hablado"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        Label { text: Math.round(sliderVolumen.value) + " %"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase; font.bold: true }
                    }
                    Slider { id: sliderVolumen; Layout.fillWidth: true; from: 0; to: 100; value: 70; stepSize: 1 }

                    Item { Layout.fillHeight: true }
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        Button {
                            text: raiz.en ? "Save changes" : "Guardar cambios"
                            Material.background: Estilo.primario
                            Material.foreground: "white"
                            onClicked: {
                                Estilo.idiomaOrdenador = comboIdioma.currentIndex === 1 ? "en" : "es"
                                raiz.guardadoVisible = true
                                timerGuardado.restart()
                            }
                        }
                        Label {
                            visible: raiz.guardadoVisible
                            text: raiz.en ? "✓ Changes saved (English)" : "✓ Cambios guardados (Español)"
                            color: Estilo.ok
                            font.pixelSize: Estilo.fuenteBase
                            font.bold: true
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                spacing: Estilo.separacion

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 230
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: raiz.en ? "Alerts" : "Avisos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        FilaActuador { Layout.fillWidth: true; nombre: raiz.en ? "Spoken alert" : "Aviso hablado"; detalle: raiz.en ? "Critical alarms in booth" : "Alarmas críticas en caseta"; textoOn: raiz.en ? "Enabled" : "Activado"; textoOff: raiz.en ? "Disabled" : "Desactivado"; activo: true }
                        FilaActuador { Layout.fillWidth: true; nombre: raiz.en ? "Sound alert" : "Aviso sonoro"; detalle: raiz.en ? "Continuous tone on critical" : "Tono continuo en crítica"; textoOn: raiz.en ? "Enabled" : "Activado"; textoOff: raiz.en ? "Disabled" : "Desactivado"; activo: true }
                        Item { Layout.fillHeight: true }
                    }
                }
                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 10
                        Label { text: raiz.en ? "Language" : "Idioma"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        ComboBox {
                            id: comboIdioma
                            Layout.fillWidth: true
                            model: ["Español", "English"]
                            currentIndex: Estilo.idiomaOrdenador === "en" ? 1 : 0
                        }
                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }
    }
}
