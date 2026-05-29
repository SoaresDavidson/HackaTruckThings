//
//  ContentView.swift
//  TabView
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
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 300.0, height: 300.0)
                .clipShape(Circle())
        }.tabItem {
            Label(label, systemImage: icon)
        }
    }
}

struct IconView: View {
    var texto: String
    var icon: String
    var size: Double = 30.0
    var body: some View {
        HStack {
            Text(texto)
            Spacer()
            Image(systemName: icon)
                .resizable()
                .frame(width: size, height: size)
        }
    }
}

struct ContentView: View {
    private var trashIcon: String = "trash.circle.fill"
    private var jake: String = "jak"
    private var personIcon: String = "person.circle.fill"
    private var taylorIcon: String = "taylor"
    private var personSlashIcon: String = "person.slash"
    private var sabrinaIcon: String = "sabrina"
    var body: some View {
        TabView {
            ItemView(cor: Color.pink, label: "ícone", icon: personIcon)
            ItemView(cor: Color.blue, label: "Lixo", icon: trashIcon)
            ItemView(cor: Color.gray, label: "Corta", icon: personSlashIcon)
            VStack {
                List {
                    Section(header: Text("List")
                        .font(.title)
                        .foregroundColor(Color.black)
                    ) {
                        IconView(texto: "ícone", icon: trashIcon)
                        IconView(texto: "lixo", icon: personIcon)
                        IconView(texto: "corta", icon: personSlashIcon)
                    }
                }
            }
            .tabItem {
                Label("Lista", systemImage: "list.bullet.clipboard")
            }

        }

    }
}

#Preview {
    ContentView()
}
