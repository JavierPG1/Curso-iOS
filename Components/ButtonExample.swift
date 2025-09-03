//
//  ButtonExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 31/07/25.
//

import SwiftUI

struct ButtonExample: View {
    var body: some View {
        Button("Saludo") {
            print("Holaaa desde el botón")
        }
        
        Button(action: {print("Hola")}, label: {
            Text("Boton 2")
                .frame(width: 100, height: 50)
                .foregroundColor(.black)
                .background(.purple)
                .cornerRadius(15) //Redondeado de los bordes
        })
    }
}

struct Counter: View {
    @State var subscribersNumber:Int = 0
    
    var body: some View {
        Button(action: {
            subscribersNumber += 1
        }, label: {
            Text("Suscriptores: \(subscribersNumber)")
                .bold()
                .font(.title)
                .frame(height: 70)
                .foregroundColor(.white)
                .background(.red)
                .cornerRadius(15) //Redondeado de los bordes
        })
    }
}

#Preview {
    Counter()
}
