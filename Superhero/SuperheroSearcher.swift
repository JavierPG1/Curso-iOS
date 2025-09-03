//
//  SuperheroSearcher.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 03/08/25.
//

import SwiftUI
import SDWebImageSwiftUI

// command + K al ejecutar el simulador, sacamos el teclado
struct SuperheroSearcher: View {
    @State var superheroName:String = ""
    @State var wrapper:ApiNetwork.Wrapper? = nil
    @State var loading:Bool = false
    
    var body: some View {
        VStack{
            //El primer text no se puede personalizar, por eso usamos el prompt
            TextField("", text: $superheroName, prompt: Text("Buscador ...").font(.title3).bold().foregroundColor(.gray))
                .font(.title3)
                .bold()
                .foregroundColor(.white)
                .padding(16)
                .border(.purple, width: 1.5)
                .padding(8)
                .autocorrectionDisabled() //Desabilita el autocorrector
                .onSubmit { //Boton de enter al terminar de escribir
                    loading = true
                    print(superheroName)
                    
                    //Task ejecuta procesos asincronos en swiftUI
                    Task{
                        do{
                            wrapper = try await ApiNetwork().getHeroesByQuery(query: superheroName)
                            //let response = try await ApiNetwork().getHeroesByQuery(query: superheroName)
                            //print(response) Probar que se consume bien la API
                        }catch{
                            print("Error")
                        }
                        loading = false
                    }
                }
            //Mostrar ese cargando
            if loading{
                ProgressView().tint(.white)
            }
            
            NavigationStack{
                List(wrapper?.results ?? []){ superhero in
                    ZStack{
                        SuperheroItem(superhero: superhero)
                        NavigationLink(destination: {SuperheroDetail(id: superhero.id)}){EmptyView()}.opacity(0)
                    }.listRowBackground(Color.backgroundApp)
                }.listStyle(.plain)
            }
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.backgroundApp)
    }
}

struct SuperheroItem: View {
    let superhero:ApiNetwork.Superhero
    
    var body: some View {
        ZStack{
            //Cargar Imagen desde URL
            WebImage(url: URL(string: superhero.image.url)).resizable()
                .indicator(.activity) //Circulo de que algo se esta cargando
                .scaledToFill()
                .frame(height: 200)
            
            VStack{
                Spacer()
                Text(superhero.name).foregroundColor(.white)
                    .font(.title)
                    .bold()
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.white.opacity(0.5))
            }
            
        }.frame(height: 200).cornerRadius(32)
        
    }
}

#Preview {
    //SuperheroItem(superhero: ApiNetwork.Superhero(id: "", name: "Goku"))
    SuperheroSearcher()
}
