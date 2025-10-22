//
//  WoodList.swift
//  Midterm_JoshuaTan
//
//  Created by Joshua Tan on 2025/10/18.
//

import SwiftUI

struct WoodList: View {
    let woodData = Bundle.main.decode([Subject].self, from: "Data.json")
    
    var body: some View {
        NavigationStack {
            List(woodData) { wood in
                NavigationLink(destination: WoodType(wood: wood)) {
                    HStack {
                        Image(wood.imageName)
                            .resizable()
                            .frame(width: 25, height: 40)
                            .layoutPriority(0)
                        Text(wood.name)
                            .layoutPriority(1)
                    }
                    
                }
            }.navigationTitle("Wood Types for Houses")
        }
    }
}


struct WoodType: View {
    let wood: Subject
    
    var body: some View {
        HStack {
            Image(wood.imageName)
                .resizable()
                .padding()
                .containerRelativeFrame(.horizontal, count: 4, span: 1, spacing: 16)
            
            VStack(alignment: .leading) {
                Text(wood.name)
                    .font(.title)
                    .bold()
                ScrollView {
                    Text(wood.description)
                }
            }
            .padding()
            .containerRelativeFrame(.horizontal, count: 4, span: 3, spacing: 16)
        }
    }
}


#Preview {
    WoodList()
}
