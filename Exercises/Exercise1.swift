//
//  ContentView.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 30/07/25.
//

import SwiftUI

struct Exercise1: View {
    var body: some View {
        VStack {
            HStack{
                Rectangle().foregroundColor(.blue)
                Rectangle().foregroundColor(.orange)
                Rectangle().foregroundColor(.yellow)
            }.frame(height: 100)
            ZStack{
                Rectangle().foregroundColor(.orange)
                Rectangle().foregroundColor(.red)
                    .frame(height: 250)
                HStack{
                    Circle().foregroundColor(.green)
                        .frame(height: 200)
                    Rectangle().foregroundColor(.black)
                        .frame(height: 235)
                    Circle().foregroundColor(.purple)
                        .frame(height: 200)
                }
            }
            HStack{
                Rectangle().foregroundColor(.blue)
                Rectangle().foregroundColor(.orange)
                Rectangle().foregroundColor(.yellow)
            }.frame(height: 100)
        }
        .background(.red)
        .padding()
    }
}

#Preview {
    Exercise1()
}
