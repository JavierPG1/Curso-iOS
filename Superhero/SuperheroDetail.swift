//
//  SuperheroDetail.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 10/08/25.
//

import SwiftUI
import SDWebImageSwiftUI
import Charts

struct SuperheroDetail: View {
    let id:String
    
    @State var superhero:ApiNetwork.SuperheroComplete? = nil
    @State var loading:Bool = true
    
    var body: some View {
        VStack{
            if loading{
                ProgressView().tint(.white)
            }else if let superhero = superhero{
                WebImage(url: URL(string: superhero.image.url))
                    .resizable()
                    .scaledToFill()
                    .frame(height: 250)
                    .clipped()
                Text(superhero.biography.fullName).bold().font(.title).foregroundColor(.white)
                
                ForEach(superhero.biography.aliases, id: \.self){ aliases in
                    Text(aliases).foregroundColor(.gray).italic()
                }
                
                if superhero.biography.alignment == "good"{
                    Text(superhero.biography.alignment).foregroundColor(.green)
                }else{
                    Text(superhero.biography.alignment).foregroundColor(.red)
                }
                SuperheroStats(stats: superhero.powerstats)
                Spacer()
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.backgroundApp)
            .onAppear{
                Task{
                    do{
                        superhero = try await ApiNetwork().getHeroById(id: id)
                    }catch{
                        superhero = nil
                    }
                    loading = false
                }
            }
    }
}

struct SuperheroStats:View {
    let stats:ApiNetwork.Powerstats
    var body: some View {
        VStack{
            
            Chart{
                SectorMark(angle: .value("Count", Int(stats.combat) ?? 0 ),
                           innerRadius: .ratio(0.6), //Ancho de la rebanada
                           angularInset: 2 //Separación entre rebanadas
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Combat"))
                
                SectorMark(angle: .value("Count", Int(stats.durability) ?? 0 ),
                           innerRadius: .ratio(0.6),
                           angularInset: 2
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Durability"))
                
                SectorMark(angle: .value("Count", Int(stats.intelligence) ?? 0 ),
                           innerRadius: .ratio(0.6),
                           angularInset: 2
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Intelligence"))
                
                SectorMark(angle: .value("Count", Int(stats.power) ?? 0 ),
                           innerRadius: .ratio(0.6),
                           angularInset: 2
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Power"))
                
                SectorMark(angle: .value("Count", Int(stats.speed) ?? 0 ),
                           innerRadius: .ratio(0.6),
                           angularInset: 2
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Speed"))
                
                SectorMark(angle: .value("Count", Int(stats.strength) ?? 0 ),
                           innerRadius: .ratio(0.6),
                           angularInset: 2
                ).cornerRadius(10)
                    .foregroundStyle(by: .value("Category", "Strength"))
                
            }
            
        }.padding(16)
            .frame(maxWidth: .infinity, maxHeight: 300)
            .background(.white)
            //.background(Color(red: 250/255, green: 218/255, blue: 221/255))
            .cornerRadius(16)
            .padding(25)
    }
}
    

#Preview {
    SuperheroDetail(id: "289")
}
