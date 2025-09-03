//
//  IMCResult.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 03/08/25.
//

/*
 command + a: Seleccionar Todo
 control + i: ordenar el codigo, reformatear
 */
import SwiftUI

struct IMCResult: View {
    let userWeight:Double
    let userHeight:Double
    
    var body: some View {
        VStack{
            Text("Tu resultado").font(.title).bold().foregroundColor(.white)
            let result = calculateIMC(weight: userWeight, height: userHeight)
            InformationView(result: result)
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundApp)
    }
}

func calculateIMC(weight:Double , height:Double) -> Double{
    let result = weight / ((height/100) * (height/100))
    return result
}

struct InformationView:View {
    let result:Double
    
    var body: some View {
        let information = getIMCResult(result: result)
        
        VStack{
            Spacer()
            Text(information.0).foregroundColor(information.2).font(.title)
            Spacer()
            Text("\(result, specifier: "%.2f")").font(.system(size: 80)).bold().foregroundColor(.white)
            Spacer()
            Text(information.1).foregroundColor(.white).font(.title2).padding(.horizontal, 8)
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundComponent).cornerRadius(15).padding(16)
    }
}

func getIMCResult(result:Double) -> (String, String, Color){
    let title:String
    let description:String
    let color:Color
    
    switch result{
    case 0.00...19.00:
        title = "Peso Bajo"
        description = "El resultado de IMC es bajo"
        color = Color.yellow
        
    case 20.00...24.99:
        title = "Peso Normal"
        description = "El resultado de IMC es normal"
        color = Color.green
        
    case 25.00...29.99:
        title = "Sobrepeso"
        description = "Estas por encima de peso segun el IMC "
        color = Color.orange
        
    case 30.00...100:
        title = "Obesidad"
        description = "Estas MUY por encima de peso segun el IMC "
        color = Color.red
        
    default:
        title = "ERROR"
        description = "Ha ocurrido un error"
        color = Color.gray
    }
    return(title, description, color)
}

#Preview {
    IMCResult(userWeight: 60, userHeight: 190)
}
