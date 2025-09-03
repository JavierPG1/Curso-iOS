//
//  LabelExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 31/07/25.
//

import SwiftUI

struct LabelExample: View {
    var body: some View {
        //Simbolo
        Label("Boxeo", systemImage: "figure.boxing")
        //Imagen
        Label(
            title: { Text("BMW").bold().italic() },
            icon: { Image("bmw")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 100) }
        )
    }
}

#Preview {
    LabelExample()
}
