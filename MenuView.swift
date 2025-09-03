//
//  MenuView.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 01/08/25.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack{
            List{
                NavigationLink(destination:IMCView()){
                    Text("IMC Calculator")
                }
                NavigationLink(destination:SuperheroSearcher()){
                    Text("Superhero Finder")
                }
                NavigationLink(destination:FavPlaces()){
                    Text("Favorite Places")
                }
            }.toolbar{
                ToolbarItem(placement: .principal){
                    Text("Curso iOS")
                        .font(.title2)
                        .bold()
                        .padding(.top, 15)
                }
            }
        }
    }
}

#Preview {
    MenuView()
}
