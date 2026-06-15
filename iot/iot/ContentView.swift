//
//  ContentView.swift
//  iot
//
//  Created by Turma02-10 on 15/06/26.
//

import SwiftUI
import Charts

struct MyChart:View {
    var series: [umidadeNoTempo]
    var body: some View {
        Chart {
            ForEach(series, id: \.self) { data in
                LineMark(
                    x: .value("Tempo", data.tempo),
                    y: .value("Umidade", data.umidade)
                )
            }
        }
        .frame(width:300, height: 300)
        .padding()

    }
}

func convertUmidade(umidade:Int) -> Int{
    let percentual = ((1024.0 - Double(umidade)) / 1024.0) * 100.0
        return max(0, min(100, Int(percentual.rounded())))
    }

struct ContentView: View {
    @StateObject private var SensorModel = SensorViewModel()
    @State private var umidade: String = ""
    @State private var seriesUmidades: [umidadeNoTempo] = []
    @State private var mostrarSheet = false

    var body: some View {
        VStack {
            if convertUmidade(umidade: SensorModel.umidade) < 50 {
                Image(convertUmidade(umidade: SensorModel.umidade) < 50 ? "sabrina" : "taylor")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220, height: 220)
            } else {
                Image("taylor")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220, height: 220)
            }

            Text("\(convertUmidade(umidade: SensorModel.umidade))%")
                .font(.system(size: 40, weight: .medium))
                .foregroundColor(.black)
            ZStack(alignment: .bottom) {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.black, lineWidth: 4)
                    .frame(width: 190, height: 260)
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.blue)
                    .frame(
                        width: 160,
                        height: CGFloat(convertUmidade(umidade: SensorModel.umidade) ?? 0) * 2
                    )
                    .padding(.bottom, 12)
                    .animation(
                        .spring(
                            response: 0.7,
                            dampingFraction: 0.8
                        ),
                        value: umidade
                    )

            }
            Button{
                mostrarSheet = true

            } label: {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.title)
                    .foregroundColor(.blue)
                    .padding(15)
                    .background(.orange)
                    .cornerRadius(12)
            }.sheet(isPresented: $mostrarSheet) {
                MyChart(series: seriesUmidades)
            }
        }
        .onAppear(perform: SensorModel.conectar)
        .onChange(of: SensorModel.tempo) { newValue in
            seriesUmidades.append(umidadeNoTempo(umidade: convertUmidade(umidade: SensorModel.umidade), tempo: newValue))
            if seriesUmidades.count > 100 {
                seriesUmidades.removeFirst(seriesUmidades.count - 100)
            }
        }
    }
}

#Preview {
    ContentView()
}
