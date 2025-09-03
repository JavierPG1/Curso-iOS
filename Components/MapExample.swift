//
//  MapExample.swift
//  iOScurso
//
//  Created by Jesus Javier Perez Guerrero on 19/08/25.
//

import SwiftUI
import MapKit

struct MapExample: View {
    
    @State var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude:19.5111400, longitude:-99.1265069),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01) //center lleva las coordenadas y Span la distancia en la que se ve el mapa, entre mas grande mas alejado se vera
        )
    )
    
    var body: some View {
        ZStack {
            MapReader{ proxy in
                Map(position: $position){
                    //Marker("UPIITA-IPN", coordinate: CLLocationCoordinate2D(latitude:19.5111400, longitude:-99.1265069))
                    
                    Annotation("UPIITA-IPN", coordinate: CLLocationCoordinate2D(latitude:19.5111400, longitude:-99.1265069)){
                        Circle().frame(height: 10).foregroundColor(.red)
                    }.annotationTitles(.visible)
                }
                .mapStyle(.standard(elevation: .realistic, showsTraffic: true))
                /*.onMapCameraChange { context in
                 print("Estamos en: \(context.region)")
                 } Coordenadas despues de pararse se actualizan
                 */
                
                //Coordenas se actualizan todo el momento
                .onMapCameraChange(frequency: .continuous) { context in
                    print("Estamos en: \(context.region)")
                }.onTapGesture { coord in
                    if let coordenates = proxy.convert(coord, from: .local){
                        withAnimation{
                            position = MapCameraPosition.region(
                                MKCoordinateRegion(
                                    center: CLLocationCoordinate2D(latitude: coordenates.latitude , longitude: coordenates.longitude),
                                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                )
                            )
                        }
                        }
                    }
            }
            VStack{
                Spacer()
                HStack{
                    Button("Norte"){
                        withAnimation{
                            position = MapCameraPosition.region(
                                MKCoordinateRegion(
                                    center: CLLocationCoordinate2D(latitude:19.750003, longitude:-98.983451),
                                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                )
                            )
                        }
                    }.padding(5).background(.white).padding()
                        
                    Button("Sur"){
                        withAnimation{
                            position = MapCameraPosition.region(
                                MKCoordinateRegion(
                                    center: CLLocationCoordinate2D(latitude:19.259230, longitude:-99.152589),
                                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                )
                            )
                        }
                    }.padding(5).background(.white).padding()
                }
            }
        }
    }
}

#Preview {
    MapExample()
}
