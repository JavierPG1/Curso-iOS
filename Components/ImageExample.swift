//
//  ImageExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 31/07/25.
//

import SwiftUI

struct ImageExample: View {
    var body: some View {
        Image("bmw")
            .resizable() //Para poder modificar el tamaño de la Image
            .scaledToFill() //Ocupa todo lo que pueda con la altura o anchura máxima
            //.scaledToFit() Encajar en el hueco con las dimensiones que se le está dando
            .frame(width: 100, height: 150)
        
        Image(systemName: "figure.boxing") //Aplicación de simbolos
            .resizable()
            .scaledToFit()
            .frame(width: 50, height: 50)
    }
}

#Preview {
    ImageExample()
}
