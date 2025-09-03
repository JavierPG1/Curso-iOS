//
//  ApiNetwork.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 04/08/25.
//

import Foundation

//Parsear información es cuando pasamos de un Json a un modelo de datos: Codable

class ApiNetwork{
    
    struct Wrapper:Codable{
        let response:String
        let results: [Superhero]
    }

    struct Superhero:Codable, Identifiable{
        let id:String
        let name:String
        let image:Imagehero
    }
    
    struct Imagehero:Codable{
        let url:String
    }
    
    struct SuperheroComplete:Codable{
        let id:String
        let name:String
        let image:Imagehero
        let powerstats:Powerstats
        let biography:Biography
    }
    
    struct Powerstats:Codable{
        let intelligence:String
        let strength:String
        let speed:String
        let durability:String
        let power:String
        let combat:String
    }
    
    struct Biography:Codable{
        let alignment:String
        let publisher:String
        let aliases:[String]
        let fullName:String
        let firstAppearance:String
        
        enum CodingKeys:String, CodingKey{
            case fullName = "full-name"
            case alignment = "alignment"
            case publisher = "publisher"
            case aliases = "aliases"
            case firstAppearance = "first-appearance"
        }
    }
    
    func getHeroesByQuery(query:String) async throws -> Wrapper{ //async subproceso asincrono, throws puede ser un error
        let url = URL(string:"https://superheroapi.com/api/dbd68e949f348b6a7a3f64011b6449d8/search/\(query)")!

        let (data, _) = try await URLSession.shared.data(from: url)
        
        let wrapper = try JSONDecoder().decode(Wrapper.self, from: data)
        
        return wrapper
    }
    
    func getHeroById(id:String) async throws -> SuperheroComplete{
        let url = URL(string:"https://superheroapi.com/api/dbd68e949f348b6a7a3f64011b6449d8/\(id)")!
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        return try JSONDecoder().decode(SuperheroComplete.self, from: data)
        
        //return superhero
    }
}
