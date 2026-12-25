import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    readonly property bool en: Estilo.idiomaOrdenador === "en"
    property var pila

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: raiz.en ? "Greenhouses" : "Invernaderos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: raiz.en ? "Choose a greenhouse to view its details" : "Elige un invernadero para ver su detalle"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignTop
            spacing: Estilo.separacion

            TarjetaZona {
                Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.preferredHeight: 300
                pila: raiz.pila
                nombre: raiz.en ? "Greenhouse 1" : "Invernadero 1"; cultivo: raiz.en ? "Tomato" : "Tomate"
                temp: "12.4"; aire: "63"; suelo: "47"; luz: "85"
                estado: "Normal"; colorEstado: Estilo.ok
                ventilacion: true; riego: false; led: false
                barras: [16, 15, 14, 14, 13, 13, 12, 12, 12, 12, 13, 14]
            }
            TarjetaZona {
                Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.preferredHeight: 300
                pila: raiz.pila
                nombre: raiz.en ? "Greenhouse 2" : "Invernadero 2"; cultivo: raiz.en ? "Pepper" : "Pimiento"
                temp: "1.8"; aire: "78"; suelo: "36"; luz: "85"
                estado: raiz.en ? "Critical · Frost" : "Crítico · Helada"; colorEstado: Estilo.peligro
                ventilacion: false; riego: true; led: false
                barras: [12, 10, 9, 7, 6, 5, 4, 3, 2, 1.8, 2.5, 4]
            }
            TarjetaZona {
                Layout.fillWidth: true; Layout.preferredWidth: 1; Layout.preferredHeight: 300
                pila: raiz.pila
                nombre: raiz.en ? "Greenhouse 3" : "Invernadero 3"; cultivo: raiz.en ? "Tomato" : "Tomate"
                temp: "11.9"; aire: "60"; suelo: "52"; luz: "85"
                estado: "Normal"; colorEstado: Estilo.ok
                ventilacion: true; riego: false; led: true
                barras: [15, 15, 14, 13, 13, 12, 12, 12, 11.9, 12, 12, 13]
            }
        }

        Item { Layout.fillHeight: true }
    }
}
