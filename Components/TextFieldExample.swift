//
//  TextFieldExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 31/07/25.
//

import SwiftUI

struct TextFieldExample: View {
    @State var email = ""
    @State var password = ""
    var body: some View {
        VStack {
            TextField("Escribe tu email", text: $email)
                .keyboardType(.emailAddress)
                .padding(16)
                .background(.gray.opacity(0.2))
                .cornerRadius(15)
                .padding(.horizontal, 32)
                .onChange(of: email) { oldValue, newValue in
                    print("Antiguo valor: \(oldValue) Nuevo valor: \(newValue)")
                }
            //SecureField: En la consola se ve el valor pero en la vista aparece **** 
            SecureField("Escribe tu contraseña", text: $password)
                .keyboardType(.emailAddress)
                .padding(16)
                .background(.gray.opacity(0.2))
                .cornerRadius(15)
                .padding(.horizontal, 32)
                .onChange(of: password) { oldValue, newValue in
                    print("Antiguo valor: \(oldValue) Nuevo valor: \(newValue)")
                }
        }
    }
}

#Preview {
    TextFieldExample()
}
