//
//  ContentView.swift
//  D1
//
//  Created by Turma02-10 on 27/05/26.
//

import SwiftUI

//func box() -> VStack<some>{
//    return VStack {
//        Rectangle().fill(Color.red)
//        Spacer().frame(width: 1.0, height: 550.0)
//        Rectangle().fill(Color.green)
//    }
//    .padding()
//    .gridCellColumns(3)
//}

struct ContentView: View {
    var body: some View {
        HStack{
            Box(color1: Color.red, color2: Color.green)
            .padding()
            .gridCellColumns(3)
            //        Spacer().frame(width: 1.0, height: 1.0)
            Spacer().frame(width: 100.0, height: 5.0)
            Box(color1: Color.blue, color2: Color.yellow)
            .padding()
            .gridCellColumns(3)
            //        Spacer().frame(width: 1.0, height: 1.0)
        }
    }
}

#Preview {
    ContentView()
}

struct Box: View {
    let color1: Color
    let color2: Color
    
    var body: some View {
        VStack {
            Rectangle().fill(color1)
            Spacer().frame(width: 1.0, height: 550.0)
            Rectangle().fill(color2)
        }
    }
}
