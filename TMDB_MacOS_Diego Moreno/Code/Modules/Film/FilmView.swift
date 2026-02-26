//
//  FilmView.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 26/2/26.
//

import SwiftUI

struct FilmView: View {
    let film: Result
    var onBack: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Button(action: onBack) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Volver")
                    }
                }
                .padding()
                .buttonStyle(.link)
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w1280\(film.posterPath ?? "")")) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(maxWidth: .infinity)
                            .clipped()
                    case .failure(_):
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 300)
                            .overlay(Text("Error al cargar imagen"))
                    case .empty:
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .frame(height: 300)
                    @unknown default:
                        EmptyView()
                    }
                }
                .cornerRadius(12)
                .padding(.horizontal)
                Text(film.title ?? "")
                    .font(.system(size: 32, weight: .bold))
                    .padding(.horizontal)
                
                Text(film.overview)
                    .font(.body)
                    .padding(.horizontal)
                    .padding(.bottom)
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
