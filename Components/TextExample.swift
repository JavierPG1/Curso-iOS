//
//  TextExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 30/07/25.
//

import SwiftUI

struct TextExample: View {
    var body: some View {
        /*
         Keyboard shorcuts:
         option + command + {/} para mover lineas arriba { y abajo }
        */
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/).font(.title) //Font: Fuente
        Text("Custom").font(.system(size: 40, weight: .heavy, design: .monospaced))
            .italic() //Estilo de texto
            .underline() //Subrayado
            .foregroundColor(.blue) //Color del componente
            .background(.yellow) //Color del fondo
        Text("Javier Javier Javier Javier Javier")
            .frame(width: 50)
            .lineLimit(3) //Los ... significan que hay mas cosas
            .lineSpacing(24) //Espacio entre textos
    }
}

#Preview {
    TextExample()
}
