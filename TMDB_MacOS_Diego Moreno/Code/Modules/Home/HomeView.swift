//
//  HomeView.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject var vm = HomeViewModel()
    @State private var selectedFilm: Result?

    var body: some View {
        ZStack {
            VStack {
                ScrollView {
                    LazyVStack(spacing: 15) {
                        ForEach(vm.popularFilms) { film in
                            Button(action: {
                                withAnimation(.spring()) {
                                    selectedFilm = film
                                }
                            }) {
                                homeList(film: film)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .opacity(selectedFilm == nil ? 1 : 0)
            
            if let film = selectedFilm {
                FilmView(film: film) {
                    withAnimation(.easeIn) {
                        selectedFilm = nil
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(NSColor.windowBackgroundColor))
                .transition(.move(edge: .trailing))
            }
        }
        .task {
            if vm.popularFilms.isEmpty {
                await vm.getPopularFilms()
            }
        }
    }
}

#Preview {
    HomeView(vm: .init())
}

private extension HomeView {
    func homeList(film: Result) -> some View {
        LazyVStack {
            HStack(alignment: .center, spacing: 12) {
                if let posterPath = film.posterPath {
                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder:  {
                        ProgressView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .frame(width: 50, height: 70)
                    .clipped()
                    .clipShape(.rect(cornerRadius: 4))
                    
                } else {
                    Rectangle()
                        .clipShape(.rect(cornerRadius: 20))
                        .overlay {
                            HStack {
                                Text("No image available")
                                    .font(.subheadline)
                                    .foregroundStyle(.white)
                                Image(systemName: "multiply")
                                    .foregroundStyle(.red)
                                    .scaledToFit()
                            }
                        }
                }
                
                Text("\(film.title ?? "")")
                    .font(.system(size: 13, weight: .medium))
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Spacer()
            }
            .frame(height: 70)
            .padding(.vertical, 0)
            .padding(.leading, 0)
            
            Divider()
                .padding(.leading, 62)
                .opacity(0.3)
        }
        .frame(maxWidth: .infinity)
    }
}
