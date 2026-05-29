//
//  ContentView.swift
//  Aula2
//
//  Created by Turma02-10 on 28/05/26.
//

import SwiftUI

struct campoTextField: View {
    var input: Binding<Double>
    var text: String
    var body: some View {
        Text(text)
        ZStack{
            HStack(alignment: .center, content: {
                Spacer()
                TextField("0", value: input, format: .number)
                    .foregroundColor(Color.black)
                    .frame(width: 20.0)
                Spacer()
            }).zIndex(1.0)
            RoundedRect(cor: Color.white, width: 250.0, height: 20.0, Radius: 20.0)
        }

    }
}

struct RoundedRect: View {
    var cor: Color
    var width: CGFloat
    var height: CGFloat
    var Radius: CGFloat
    var body: some View {
        RoundedRectangle(cornerRadius: Radius)
            .fill(cor)
            .frame(width: width, height: height)
            .zIndex(-1.0)
    }
}

struct CalcButton:View {
    var body: some View {
        ZStack(content: {
            Text("CALCULAR")
            RoundedRect(cor: Color.black, width: 130.0, height: 40.0, Radius: 10.0)
        })
    }
}

struct ImageContainer:View {
    var imagePath: String
    var body: some View {
        Image(imagePath)
            .resizable()
            .scaledToFit()
            .frame(width: 300.0, height: 300.0)
            .clipShape(Circle())
            .containerShape(Circle())
    }
}

func calcValue(dist:Double, temp:Double) -> Double{
    return dist / temp
}

func newAnimal(speed: Double) -> String{
    switch speed {
    case 0..<10:
        return "torkoal"
    case 0..<30:
        return "dophan"
    case 0..<70:
        return "coisa"
    case 0..<90:
        return "Pyroar"
    case 0...130:
        return "regieleki"
    default:
       return "cade"
    }
}

func newBackGroundColor(speed: Double) -> Color{
    switch speed {
    case 0..<10:
        return Color.green
    case 10..<30:
        return Color.blue
    case 30..<70:
        return Color.orange
    case 70..<90:
        return Color.yellow
    case 90...130:
        return Color.red
    default:
        return Color.gray
    }
}

struct ContentView: View {
    @State private var userInput: Double = 0.0
    @State private var userInput2: Double = 0.0
    @State private var calc: Bool = false
    @State private var result: Double = 0.0
    @State private var imagePath: String = "cade"
    @State private var cor: Color = Color.gray
    var body: some View {
        ZStack {
            Color(cor)
                .ignoresSafeArea()
            VStack(alignment: .center, content: {
                
                campoTextField(input: $userInput, text: "Digite a distância (Km)")
                
                campoTextField(input: $userInput2, text: "Digite o tempo (h)")
                    
                Button {
                    result = calcValue(dist: userInput, temp: userInput2)
                    calc = true
                    imagePath = newAnimal(speed: result)
                    cor = newBackGroundColor(speed: result)
                } label: {
                    CalcButton()
                }.padding()
                
                Text("\(result), km/h").padding()
                
                ImageContainer(imagePath: imagePath).padding()
                Spacer()
                ZStack{
                    VStack {
                        Text("TORKOAL  (0 - 9.9km/h").foregroundColor(Color.green)
                        Text("DOPHAN  (10 - 30km/h").foregroundColor(Color.blue)
                        Text("ESPATHRA (30 - 70km/h").foregroundColor(Color.orange)
                        Text("PYROAR  (70 - 90km/h").foregroundColor(Color.yellow)
                        Text("REGIELEKI  (90 - 130km/h").foregroundColor(Color.red)
                    }
                    RoundedRect(cor: Color.black, width: 250.0, height: 140.0, Radius: 15.0)
                }.padding()
                Spacer()
                
            }
            )
            
        }
        
    }
}

#Preview {
    ContentView()
}
