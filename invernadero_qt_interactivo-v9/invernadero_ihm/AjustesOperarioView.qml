import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOperario === "en"
    property bool avisoHablado: true
    property bool avisoSonoro: true
    property bool ordenesVoz: false
    property bool guardadoVisible: false

    Timer {
        id: timerGuardado
        interval: 2500
        onTriggered: raiz.guardadoVisible = false
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        ColumnLayout {
            spacing: 2
            Label { text: raiz.en ? "Touch panel settings" : "Ajustes del panel táctil"; font.pixelSize: 28; font.bold: true; color: Estilo.texto }
            Label { text: raiz.en ? "Language, spoken/sound alerts, volume and voice control" : "Idioma, avisos hablados/sonoros, volumen y control por voz"; font.pixelSize: 16; color: Estilo.textoSuave }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 16

            Tarjeta {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 12
                    Label { text: raiz.en ? "Alerts and voice" : "Avisos y voz"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Spoken alerts" : "Avisos hablados"
                        detalle: raiz.en ? "Voice readout for critical alerts" : "Lectura por voz de alertas críticas"
                        textoOn: raiz.en ? "Enabled" : "Activado"
                        textoOff: raiz.en ? "Disabled" : "Desactivado"
                        activo: raiz.avisoHablado
                        onActivoChanged: raiz.avisoHablado = activo
                    }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Sound alerts" : "Avisos sonoros"
                        detalle: raiz.en ? "Alert tone on touch screen" : "Tono de alerta en pantalla táctil"
                        textoOn: raiz.en ? "Enabled" : "Activado"
                        textoOff: raiz.en ? "Disabled" : "Desactivado"
                        activo: raiz.avisoSonoro
                        onActivoChanged: raiz.avisoSonoro = activo
                    }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Voice commands" : "Órdenes por voz"
                        detalle: raiz.en ? "Allow operator voice commands" : "Permitir comandos de voz del operario"
                        textoOn: raiz.en ? "Enabled" : "Activado"
                        textoOff: raiz.en ? "Disabled" : "Desactivado"
                        activo: raiz.ordenesVoz
                        onActivoChanged: raiz.ordenesVoz = activo
                    }
                    Item { Layout.fillHeight: true }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                spacing: 16

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 160
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 10
                        RowLayout {
                            Layout.fillWidth: true
                            Label { text: raiz.en ? "Alert volume" : "Volumen de avisos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true; Layout.fillWidth: true }
                            Label { text: Math.round(sliderVolOp.value) + " %"; color: Estilo.primario; font.pixelSize: 18; font.bold: true }
                        }
                        Slider {
                            id: sliderVolOp
                            Layout.fillWidth: true
                            from: 0
                            to: 100
                            value: 75
                            stepSize: 1
                            enabled: raiz.avisoHablado || raiz.avisoSonoro
                        }
                        Label {
                            text: (raiz.avisoHablado || raiz.avisoSonoro)
                                  ? (raiz.en ? "Adjust the audio output level" : "Ajusta el nivel de salida de audio")
                                  : (raiz.en ? "Enable alerts to adjust the volume" : "Activa los avisos para ajustar el volumen")
                            color: Estilo.textoSuave
                            font.pixelSize: Estilo.fuentePequena
                        }
                    }
                }

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 12
                        Label { text: raiz.en ? "Panel language" : "Idioma del panel"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        ComboBox {
                            id: comboIdiomaOp
                            Layout.fillWidth: true
                            model: ["Español", "English"]
                            currentIndex: Estilo.idiomaOperario === "en" ? 1 : 0
                        }
                        Item { Layout.fillHeight: true }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12
                            Button {
                                text: raiz.en ? "Save changes" : "Guardar cambios"
                                Material.background: Estilo.primario
                                Material.foreground: "white"
                                onClicked: {
                                    Estilo.idiomaOperario = comboIdiomaOp.currentIndex === 1 ? "en" : "es"
                                    raiz.guardadoVisible = true
                                    timerGuardado.restart()
                                }
                            }
                            Label {
                                visible: raiz.guardadoVisible
                                text: raiz.en ? "✓ Saved (English)" : "✓ Guardado (Español)"
                                color: Estilo.ok
                                font.pixelSize: Estilo.fuenteBase
                                font.bold: true
                            }
                        }
                    }
                }
            }
        }
    }
}
