//
//  CustomDialog.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 20/08/25.
//

import SwiftUI

struct CustomDialog<Content:View>: View {
    
    let closeDialog:() -> Void //Enviarnos bloques de código
    let onDismissOutside:Bool
    let content:Content
    
    var body: some View {
        ZStack{
            Rectangle().fill(.gray.opacity(0.7))
                .ignoresSafeArea()
                .onTapGesture {
                    if onDismissOutside{
                        withAnimation{
                            closeDialog()
                        }
                    }
                }
            content
                .frame(width: UIScreen.main.bounds.size.width-100, height: 300)
                .padding()
                .background(.white)
                .cornerRadius(16)
                .overlay(alignment: .topTrailing){ //topTrailing arriba a la derecha
                    Button(action: {
                        withAnimation{
                            closeDialog()
                        }
                    }, label: {Image(systemName: "xmark.circle")
                        }).foregroundColor(.gray).padding(32)
                }
            
        }.ignoresSafeArea()
            .frame(width: UIScreen.main.bounds.size.width,
                   height: UIScreen.main.bounds.size.height,
                   alignment: .center)
    }
}
