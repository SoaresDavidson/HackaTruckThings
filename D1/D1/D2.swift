//
//  SwiftUIView.swift
//  D1
//
//  Created by Turma02-10 on 27/05/26.
//

import SwiftUI


struct D2: View {
    var body: some View {
            Image("heart")
            HStack {
                Image("foto")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100.0, height: 100.0)
                    .clipShape(Circle())
                Spacer().frame(width: 20.0, height: 1.0)
                VStack{
                    MyPrint(texto: "Amor da minha vida!", color: Color.red)
                    MyPrint(texto: "Linda!", color: Color.green)
                    MyPrint(texto: "Perfeita!", color: Color.blue)
                    
                }
            }.gridCellColumns(2)
        
    }
}

#Preview {
    D2()
}

struct MyPrint: View {
    let texto: String
    let color: Color
    var body: some View {
        Text(texto)
            .frame(width: 200.0, height: 20.0)
            .lineLimit(nil)
            
            
    }
}
