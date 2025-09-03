//
//  ListExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 03/08/25.
//

import SwiftUI

var pokemons = [
    Pokemon(name: "Pikachu"),
    Pokemon(name: "Charizar"),
    Pokemon(name: "Greninja"),
    Pokemon(name: "Gyarados")
]

var bijus = [
    Beast(name: "Kurama"),
    Beast(name: "Shukaku"),
    Beast(name: "Matatabi"),
    Beast(name: "Son Goku"),
    Beast(name: "Kurama")
]

struct ListExample: View {
    var body: some View {
/*        //1era Opción
        List{
            ForEach(pokemons, id:\.name) { pokemon in
                /*@START_MENU_TOKEN@*/Text(pokemon.name)/*@END_MENU_TOKEN@*/
            }
        }
        
        //2da opción
        List(bijus) { beast in
            /*@START_MENU_TOKEN@*/Text(beast.name)/*@END_MENU_TOKEN@*/
        }
        
        /*2da Opción con ForEach
        List{
            ForEach(bijus) { biju in
                /*@START_MENU_TOKEN@*/Text(biju.name)/*@END_MENU_TOKEN@*/
            }
        }*/
*/
        List{
            Section(header: Text("Pokemons")) {
                ForEach(pokemons, id:\.name) { pokemon in
                    /*@START_MENU_TOKEN@*/Text(pokemon.name)/*@END_MENU_TOKEN@*/
                }
            }
            Section(header: Text("Bijus")) {
                ForEach(bijus) { biju in
                    /*@START_MENU_TOKEN@*/Text(biju.name)/*@END_MENU_TOKEN@*/
                }
            }
        }.listStyle(.automatic)
    }
}

struct Pokemon{
    let name:String
}

struct Beast: Identifiable{ //Corresponde a 2da opción
    var id = UUID() //Id
    let name:String
}

#Preview {
    ListExample()
}
