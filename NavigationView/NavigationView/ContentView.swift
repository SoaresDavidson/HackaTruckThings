//
//  ContentView.swift
//  NavigationView
//
//  Created by Turma02-10 on 29/05/26.
//

import SwiftUI

struct ItemView: View {
    var cor: Color
    var label: String
    var icon: String

    var body: some View {
        ZStack {
            Color(cor)
                .ignoresSafeArea()
            Image(icon)
                .resizable()
                .scaledToFit()
                .frame(width: 300.0, height: 300.0)
                .clipShape(Circle())
        }.navigationTitle(Text(label))
    }
}


struct IconView: View {
    var icon: String
    var cornerRadius: Double = 20.0
    var size: Double = 150.0
    var body: some View {
        Image(icon)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

struct NavigationItemView: View {
    var cor: Color
    var label: String
    var icon: String
    var body: some View {
        NavigationLink(destination: ItemView(cor: cor, label: label, icon:icon)) {
            HStack {
                IconView(icon: icon)
            }
        }
    }
}


struct ContentView: View {
    @State private var mensagem: String = ""
    private var trashIcon: String = "trash.circle.fill"
    private var jakeIcon: String = "jake"
    private var personIcon: String = "person.circle.fill"
    private var taylorIcon: String = "taylor"
    private var personSlashIcon: String = "person.slash"
    private var sabrinaIcon: String = "sabrina"
    private var listIcon: String = "list.bullet.clipboard"
    private var britneyIcon: String = "spears"
    private var vgridSize: CGFloat = 20.0
    let columns = [
        GridItem(.flexible(), spacing: 0.1),
        GridItem(.flexible(), spacing: 0.1),
    ]
    
    var body: some View {
        NavigationStack {
            TextField("Digite uma mensagem", text: $mensagem)
                .multilineTextAlignment(.center)
                .font(.title)
                .padding()
            LazyVGrid(columns: columns, spacing: 10.0){
                NavigationItemView(cor: .pink, label: mensagem, icon: taylorIcon)
                    .navigationTitle(Text("Menus de famosos"))
                NavigationItemView(cor: .blue, label: mensagem, icon: sabrinaIcon)
                NavigationItemView(cor: .yellow, label: mensagem, icon: jakeIcon)
                NavigationItemView(cor: .red, label: mensagem, icon: britneyIcon)
            
            }
            
        }
       
    }
}

#Preview {
    ContentView()
}
