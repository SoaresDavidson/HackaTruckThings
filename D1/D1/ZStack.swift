//
//  ZStack.swift
//  D1
//
//  Created by Turma02-10 on 27/05/26.
//


import SwiftUI

struct Welcome: View {
    var input: String
    var body: some View {
        Text("Junte-se a alcateia, " + input)
            .font(.system(.largeTitle, design: .rounded))
            .fontWeight(.bold)
    }
}

struct D3: View {
    @State private var userInput: String = ""
    @State private var alerta: Bool = false
    
    var body: some View {
        VStack{
            Welcome(input: userInput)
            HStack{
                Spacer().frame(width: 150.0)
                TextField("Qual seu nome..", text: $userInput)
                Spacer().frame(width: 100.0)
            }
            Spacer()
            ZStack {
                Image("Image 1")
                    .resizable()
                    .opacity(0.55)
                    .scaledToFill()
                    .frame(width: 700.0, height: 400.0)
                Image("Image")
                    .resizable()
                    .zIndex(-1.0)
                    .scaledToFit()
//                    .frame(width: 100.0, height: 100.0)
            }.zIndex(-1.0)
            Spacer()
            Button {
                alerta = true
            } label: {
                Image(systemName: "dog.fill")
                    .font(.largeTitle)
                    .foregroundColor(.black)
            }.alert("AAAAAAAUUUUUUU!", isPresented: $alerta) {
                Button("OK", role: .cancel) { }
            }message: {
                Text("BABY IM PRAYING ON YOU TONIGHT!")
            }
        }
    }
}

#Preview {
    D3()
}
