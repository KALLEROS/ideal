// El widget de la pantalla bloqueada: solo muestra cómo vas. Al tocarlo se abre la app.
import SwiftUI
import WidgetKit

struct VistaBloqueo: View {
    let datos: DatosWidget
    let familia: WidgetFamily

    private var porcentaje: Int { datos.puntaje ?? 0 }
    private var textoRacha: String {
        datos.racha == 0 ? "Sin racha todavía" : datos.racha == 1 ? "1 día de racha" : "\(datos.racha) días de racha"
    }

    var body: some View {
        switch familia {
        case .accessoryInline:
            Label(datos.racha > 0 ? "\(porcentaje)% · \(textoRacha)" : "Hoy \(porcentaje)%", systemImage: datos.racha > 0 ? "flame.fill" : "circle.bottomhalf.filled")
        case .accessoryRectangular:
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(datos.redondo ? "Día redondo" : "Hoy").font(.system(.headline, design: .rounded))
                    Spacer(minLength: 4)
                    Text("\(porcentaje)%").font(.system(.headline, design: .rounded)).monospacedDigit()
                }
                .widgetAccentable()
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(.primary.opacity(0.25))
                        Capsule().fill(.primary).frame(width: geo.size.width * CGFloat(porcentaje) / 100)
                    }
                }
                .frame(height: 6)
                .widgetAccentable()
                Label(datos.racha > 0 ? textoRacha : "\(datos.cumplidos) de \(datos.habitos.count) cumplidos",
                      systemImage: datos.racha > 0 ? "flame.fill" : "circle.bottomhalf.filled")
                    .font(.system(.caption, design: .rounded))
                    .lineLimit(1)
            }
        default:
            Gauge(value: Double(porcentaje), in: 0...100) {
                Image(systemName: "flame.fill")
            } currentValueLabel: {
                VStack(spacing: -1) {
                    Image(systemName: datos.rachaEncendida ? "flame.fill" : "flame").font(.system(size: 13, weight: .bold))
                    Text("\(datos.racha)").font(.system(size: 17, weight: .heavy, design: .rounded)).monospacedDigit()
                }
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .widgetAccentable()
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(Text("Hoy \(porcentaje) por ciento, \(textoRacha)"))
        }
    }
}
