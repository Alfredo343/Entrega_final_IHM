import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOperario === "en"
    property string title: en ? "Operator | Touch panel" : "Operario | Panel táctil"
    readonly property var pila: StackView.view
    readonly property bool tieneAjustes: true

    function abrirAjustes() {
        raiz.pila.push("qrc:/AjustesOperarioView.qml", {
            title: raiz.en ? "Operator | Settings" : "Operario | Ajustes"
        })
    }

    readonly property var invernaderos: [
        {
            nombre: en ? "Greenhouse 1" : "Invernadero 1",
            cultivo: en ? "Tomato" : "Tomate",
            temp: "12.4", aire: "63", suelo: "47", luz: "85",
            estado: "Normal", color: Estilo.ok,
            equipo: en ? "Vents open" : "Ventanas abiertas",
            ventilacion: true, riego: false, led: false,
            barras: [16, 15, 14, 14, 13, 13, 12, 12, 12, 12, 13, 14]
        },
        {
            nombre: en ? "Greenhouse 2" : "Invernadero 2",
            cultivo: en ? "Pepper" : "Pimiento",
            temp: "1.8", aire: "78", suelo: "36", luz: "85",
            estado: en ? "Critical frost" : "Helada crítica", color: Estilo.peligro,
            equipo: en ? "Heating active" : "Calefacción activa",
            ventilacion: false, riego: true, led: true,
            barras: [12, 10, 9, 7, 6, 5, 4, 3, 2, 1.8, 2.5, 4]
        },
        {
            nombre: en ? "Greenhouse 3" : "Invernadero 3",
            cultivo: en ? "Tomato" : "Tomate",
            temp: "11.9", aire: "60", suelo: "52", luz: "85",
            estado: "Normal", color: Estilo.ok,
            equipo: en ? "Vents open" : "Ventanas abiertas",
            ventilacion: true, riego: false, led: false,
            barras: [15, 15, 14, 13, 13, 12, 12, 12, 11.9, 12, 12, 13]
        }
    ]

    function abrirZona(item) {
        raiz.pila.push("qrc:/ZonaDetalle.qml", {
            nombre: item.nombre,
            cultivo: item.cultivo,
            temp: item.temp,
            aire: item.aire,
            suelo: item.suelo,
            luz: item.luz,
            estado: item.estado,
            colorEstado: item.color,
            ventilacion: item.ventilacion,
            riego: item.riego,
            led: item.led,
            barras: item.barras
        })
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2
            Label { text: raiz.en ? "Operator panel" : "Panel del operario"; font.pixelSize: 30; font.bold: true; color: Estilo.texto }
            Label { text: raiz.en ? "Tap a greenhouse to view its details and control actuators" : "Pulsa un invernadero para ver su detalle y controlar sus actuadores"; font.pixelSize: 18; color: Estilo.textoSuave }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 16
            Repeater {
                model: raiz.invernaderos
                delegate: Tarjeta {
                    id: card
                    required property var modelData
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    scale: area.pressed ? 0.97 : (area.containsMouse ? 1.01 : 1.0)
                    Behavior on scale { NumberAnimation { duration: 100 } }
                    border.color: area.containsMouse ? modelData.color : Estilo.borde
                    border.width: area.containsMouse ? 2 : 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 12
                        Rectangle { Layout.fillWidth: true; height: 8; color: card.modelData.color; radius: 4 }
                        Label { text: card.modelData.nombre; font.pixelSize: 24; font.bold: true; color: Estilo.texto }
                        Label { text: card.modelData.cultivo; font.pixelSize: 18; color: Estilo.textoSuave }
                        Label { text: card.modelData.estado; font.pixelSize: 22; font.bold: true; color: card.modelData.color }
                        Label { text: card.modelData.temp + " °C"; font.pixelSize: 36; font.bold: true; color: Estilo.texto }
                        Label { text: (raiz.en ? "Air humidity: " : "Humedad aire: ") + card.modelData.aire + " %"; font.pixelSize: 18; color: Estilo.texto }
                        Label { text: (raiz.en ? "Soil humidity: " : "Humedad suelo: ") + card.modelData.suelo + " %"; font.pixelSize: 18; color: Estilo.texto }
                        Item { Layout.fillHeight: true }
                        RowLayout {
                            Layout.fillWidth: true
                            Label { text: card.modelData.equipo; font.pixelSize: 18; color: Estilo.textoSuave; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            Label { text: raiz.en ? "View →" : "Ver →"; font.pixelSize: 16; font.bold: true; color: Estilo.primario }
                        }
                    }

                    MouseArea {
                        id: area
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: raiz.abrirZona(card.modelData)
                    }
                }
            }
        }

        Rectangle {
            id: alertaBanner
            Layout.fillWidth: true
            Layout.preferredHeight: 74
            radius: 12
            color: alertaArea.containsMouse ? "#F5D7D2" : "#FBE8E5"
            border.color: alertaArea.containsMouse ? Estilo.peligro : "transparent"
            border.width: 2
            scale: alertaArea.pressed ? 0.99 : 1.0
            Behavior on scale { NumberAnimation { duration: 80 } }

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 2
                Label {
                    Layout.alignment: Qt.AlignHCenter
                    text: raiz.en ? "Alert: critical frost in Greenhouse 2 · 1.8 °C" : "Alerta: helada crítica en Invernadero 2 · 1.8 °C"
                    color: Estilo.peligro
                    font.pixelSize: 20
                    font.bold: true
                }
                Label {
                    Layout.alignment: Qt.AlignHCenter
                    text: raiz.en ? "Solution: close vents and keep heating on · Tap here to go to Greenhouse 2 →" : "Solución: cierra ventanas y mantén activa la calefacción · Pulsa aquí para ir al Invernadero 2 →"
                    color: "#8C2C22"
                    font.pixelSize: 15
                }
            }

            MouseArea {
                id: alertaArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: raiz.abrirZona(raiz.invernaderos[1])
            }
        }
    }
}
