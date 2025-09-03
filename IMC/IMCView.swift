//
//  IMCView.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 01/08/25.
//

import SwiftUI

struct IMCView: View {

//Opcion 1 para el titulo
/*    init(){ //Cambiar color de titulo de la app
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.white]
    }
 */
    @State var gender:Int = 0
    @State var height:Double = 150
    @State var age:Int = 18
    @State var weight:Int = 60
    
    var body: some View {
        VStack{
            HStack{
                ToggleButton(text: "Masculino", imageName: "figure.stand", gender: 0, selectedGender: $gender)
                ToggleButton(text: "Femenino", imageName: "figure.stand.dress", gender: 1, selectedGender: $gender)
            }
            HeightCalculator(selectedHeight: $height)
            HStack{
                CounterButton(text: "Edad", number: $age)
                CounterButton(text: "Peso", number: $weight)
            }
            IMCCalculatorButton(userWeight: Double(weight), userHeight: height)
        }.frame(maxWidth: .infinity, maxHeight: .infinity) //Ocupar todo el espacio
            .background(.backgroundApp)
            //.navigationBarBackButtonHidden() ocultar boton de "back"
            //.navigationTitle("IMC Calculator")
            .toolbar{ //Opción 2 para poner un titulo
                ToolbarItem(placement: .principal) {
                    Text("IMC Calculator").foregroundColor(.white)
                }
            }
    }
}

struct ToggleButton:View {
    let text:String
    let imageName:String
    let gender:Int
    @Binding var selectedGender:Int
    
   
    var body: some View {
        
        let color = if(gender == selectedGender){
            Color.backgroundSelected
        }else{
            Color.backgroundComponent
        }
        
        Button(action: {
            selectedGender = gender
        }){
            VStack{
                Image(systemName: imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .foregroundColor(.white)
                InformationText(text: text)
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(color)
        }
    }
}

struct InformationText:View {
    let text:String
    
    var body: some View {
        Text(text)
            .font(.largeTitle).bold().foregroundColor(.white)
            
    }
}

struct TitleText:View {
    let text:String
    
    var body: some View {
        Text(text)
            .font(.title2).foregroundColor(.gray)
            
    }
}

struct HeightCalculator:View {
    @Binding var selectedHeight:Double
    
    var body: some View {
        VStack{
            TitleText(text: "Altura")
            InformationText(text: "\(Int(selectedHeight)) cm")
            Slider(value: $selectedHeight, in: 100...220, step: 1).accentColor(.purple).padding(.horizontal, 16)
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundComponent)
    }
}

struct CounterButton:View {
    let text:String
    @Binding var number:Int
    
    var body: some View {
        VStack{
            TitleText(text: text)
            InformationText(text: String(number))
            HStack{
                Button(action: {
                    if (number > 0) {
                        number -= 1
                    }
                }){
                        ZStack{
                            Circle().frame(width: 70, height: 70)
                                .foregroundColor(.purple)
                            Image(systemName: "minus")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                                .foregroundColor(.white)
                        }
                }
                
                Button(action:{
                    if(number < 100){
                        number += 1
                    }
                }){
                        ZStack{
                            Circle().frame(width: 70, height: 70)
                                .foregroundColor(.purple)
                            Image(systemName: "plus")
                                .resizable()
                                .frame(width: 30, height: 30)
                                .foregroundColor(.white)
                        }
                }
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundComponent)
    }
}

struct IMCCalculatorButton:View {
    let userWeight:Double
    let userHeight:Double
    
    var body: some View {
        NavigationStack{
            NavigationLink(destination: {IMCResult(userWeight: userWeight, userHeight: userHeight)}){
                Text("CALCULAR")
                    .font(.title).bold().foregroundColor(.purple)
                    .frame(maxWidth: .infinity, maxHeight: 100)
                    .background(.backgroundComponent)
            }
        }
    }
}

#Preview {
    IMCView()
}
