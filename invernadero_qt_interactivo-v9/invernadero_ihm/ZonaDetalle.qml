import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOperario === "en"
    property string title: nombre
    property string nombre: ""
    property string cultivo: ""
    property string temp: ""
    property string aire: ""
    property string suelo: ""
    property string luz: ""
    property string estado: ""
    property color colorEstado: Estilo.ok
    property bool ventilacion: false
    property bool riego: false
    property bool led: false
    property var barras: []
    readonly property var barrasActuales: {
        if (rangoTabs.currentIndex === 0) return raiz.barras
        if (rangoTabs.currentIndex === 1) return raiz.barras.map(v => Math.max(1, v * 0.9 + 1.5))
        return raiz.barras.map(v => Math.max(1.5, v * 0.8 + 2.5))
    }
    readonly property var etiquetasTiempo: {
        if (rangoTabs.currentIndex === 0) {
            return raiz.en
                   ? ["-22h", "-20h", "-18h", "-16h", "-14h", "-12h", "-10h", "-8h", "-6h", "-4h", "-2h", "Now"]
                   : ["-22h", "-20h", "-18h", "-16h", "-14h", "-12h", "-10h", "-8h", "-6h", "-4h", "-2h", "Ahora"]
        } else if (rangoTabs.currentIndex === 1) {
            return raiz.en
                   ? ["-7d", "", "-6d", "", "-5d", "", "-4d", "", "-3d", "-2d", "-1d", "Now"]
                   : ["-7d", "", "-6d", "", "-5d", "", "-4d", "", "-3d", "-2d", "-1d", "Hoy"]
        } else {
            return raiz.en
                   ? ["-30d", "", "-25d", "", "-20d", "", "-15d", "", "-10d", "", "-5d", "Now"]
                   : ["-30d", "", "-25d", "", "-20d", "", "-15d", "", "-10d", "", "-5d", "Hoy"]
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
                Label { Layout.fillWidth: true; text: raiz.cultivo; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
            }
            Rectangle {
                id: badgeEstado
                readonly property bool esAlerta: raiz.colorEstado === Estilo.peligro
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: badgeRow.implicitWidth + (esAlerta ? 34 : 26)
                implicitHeight: esAlerta ? 46 : 40
                radius: 12
                color: esAlerta
                       ? "#FBE8E5"
                       : Qt.rgba(raiz.colorEstado.r, raiz.colorEstado.g, raiz.colorEstado.b, 0.12)
                border.color: raiz.colorEstado
                border.width: esAlerta ? 2 : 1.5

                SequentialAnimation on border.color {
                    running: badgeEstado.esAlerta
                    loops: Animation.Infinite
                    ColorAnimation { from: Estilo.peligro; to: "#E6A39B"; duration: 900; easing.type: Easing.InOutQuad }
                    ColorAnimation { from: "#E6A39B"; to: Estilo.peligro; duration: 900; easing.type: Easing.InOutQuad }
                }

                RowLayout {
                    id: badgeRow
                    anchors.centerIn: parent
                    spacing: 8
                    Rectangle {
                        visible: badgeEstado.esAlerta
                        width: 10
                        height: 10
                        radius: 5
                        color: Estilo.peligro
                    }
                    Label {
                        text: raiz.estado
                        font.pixelSize: badgeEstado.esAlerta ? 18 : 15
                        font.bold: true
                        color: raiz.colorEstado
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Estilo.separacion
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Indoor temp." : "Tª interior"; valor: raiz.temp; unidad: "°C"; estado: raiz.colorEstado }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Air humidity" : "Humedad aire"; valor: raiz.aire; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Soil humidity" : "Humedad suelo"; valor: raiz.suelo; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: raiz.en ? "Radiation" : "Radiación"; valor: raiz.luz; unidad: "W/m²" }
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
                    spacing: 10
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: raiz.en ? "Temperature trend" : "Tendencia de temperatura"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true; Layout.fillWidth: true }
                        TabBar {
                            id: rangoTabs
                            Layout.preferredWidth: 280
                            TabButton { text: "24 h" }
                            TabButton { text: raiz.en ? "7 days" : "7 días" }
                            TabButton { text: raiz.en ? "30 days" : "30 días" }
                        }
                    }

                    // Área principal de la gráfica con eje Y (0–20 °C) y eje X (Tiempo) perfectamente alineados
                    Item {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.topMargin: 8

                        // Eje Y: Item (no Column) para que `y` posicione cada etiqueta exactamente sobre su línea guía
                        Item {
                            id: ejeY
                            width: 40
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: 24
                            Repeater {
                                model: [20, 15, 10, 5, 0]
                                Label {
                                    anchors.right: parent.right
                                    anchors.rightMargin: 6
                                    y: (index / 4) * ejeY.height - height / 2
                                    text: modelData + "°C"
                                    color: Estilo.textoSuave
                                    font.pixelSize: 10
                                }
                            }
                        }

                        // Zona de dibujo (líneas guía + ejes + barras)
                        Item {
                            id: areaGrafica
                            anchors.left: ejeY.right
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: 24

                            // Líneas de cuadrícula horizontales (20, 15, 10, 5, 0 °C)
                            Repeater {
                                model: [0, 1, 2, 3, 4]
                                Rectangle {
                                    x: 0
                                    y: (modelData / 4) * areaGrafica.height
                                    width: areaGrafica.width
                                    height: modelData === 4 ? 1.5 : 1
                                    color: modelData === 4 ? Estilo.textoSuave : Estilo.borde
                                }
                            }

                            // Eje vertical Y
                            Rectangle {
                                x: 0
                                y: 0
                                width: 1.5
                                height: areaGrafica.height
                                color: Estilo.textoSuave
                            }

                            // Barras y etiquetas X dentro de la misma columna para alineación exacta
                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 6
                                anchors.rightMargin: 6
                                anchors.bottomMargin: -24
                                spacing: 4
                                Repeater {
                                    model: raiz.barrasActuales
                                    Item {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        Layout.preferredWidth: 1

                                        // Contenedor de la barra (por encima del eje X)
                                        Item {
                                            anchors.left: parent.left
                                            anchors.right: parent.right
                                            anchors.top: parent.top
                                            anchors.bottom: parent.bottom
                                            anchors.bottomMargin: 24

                                            Rectangle {
                                                id: barraRect
                                                anchors.bottom: parent.bottom
                                                anchors.horizontalCenter: parent.horizontalCenter
                                                width: Math.max(8, parent.width * 0.62)
                                                height: Math.max(2, parent.height * Math.min(20, Math.max(0, modelData)) / 20)
                                                radius: 3
                                                color: modelData <= 2 ? Estilo.peligro : Estilo.primario
                                                Behavior on height { NumberAnimation { duration: 200; easing.type: Easing.OutQuad } }
                                            }
                                            Label {
                                                anchors.bottom: barraRect.top
                                                anchors.bottomMargin: 2
                                                anchors.horizontalCenter: barraRect.horizontalCenter
                                                text: Number(modelData).toFixed(1)
                                                color: modelData <= 2 ? Estilo.peligro : Estilo.textoSuave
                                                font.pixelSize: 9
                                                font.bold: modelData <= 2
                                            }
                                        }

                                        // Etiqueta del eje X centrada exactamente bajo esta barra
                                        Label {
                                            anchors.left: parent.left
                                            anchors.right: parent.right
                                            anchors.bottom: parent.bottom
                                            height: 20
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                            text: index < raiz.etiquetasTiempo.length ? raiz.etiquetasTiempo[index] : ""
                                            color: Estilo.textoSuave
                                            font.pixelSize: 9
                                        }
                                    }
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Label {
                            text: rangoTabs.currentIndex === 0 ? (raiz.en ? "24 h ago" : "Hace 24 h") : (rangoTabs.currentIndex === 1 ? (raiz.en ? "7 days ago" : "Hace 7 días") : (raiz.en ? "30 days ago" : "Hace 30 días"))
                            color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena; Layout.fillWidth: true
                        }
                        Label { text: raiz.en ? "Now" : "Ahora"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                    }
                }
            }

            Tarjeta {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 8
                    Label { text: raiz.en ? "Greenhouse actuators" : "Actuadores del invernadero"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Roof vents" : "Ventanas cenitales"
                        detalle: raiz.en ? "Open / close" : "Apertura / cierre"
                        textoOn: raiz.en ? "Open" : "Abierto"
                        textoOff: raiz.en ? "Closed" : "Cerrado"
                        activo: raiz.ventilacion
                    }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Irrigation valve" : "Válvula de riego"
                        detalle: raiz.en ? "Sector irrigation" : "Riego por sectores"
                        textoOn: raiz.en ? "Running" : "En marcha"
                        textoOff: raiz.en ? "Stopped" : "Parado"
                        activo: raiz.riego
                    }
                    FilaActuador {
                        Layout.fillWidth: true
                        nombre: raiz.en ? "Heating" : "Calefacción"
                        detalle: raiz.en ? "Frost protection" : "Protección helada"
                        textoOn: raiz.en ? "Running" : "En marcha"
                        textoOff: raiz.en ? "Stopped" : "Parado"
                        activo: raiz.led
                    }
                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
}
