import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = PokemonViewModel()

  
    @State private var pokemonQuery: String = ""

    var body: some View {
        VStack {
           
            TextField("Digite o nome ou ID do Pokémon", text: $pokemonQuery)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())

            
            Button(action: {
                buscarPokemon()
            }) {
                Text("Buscar Pokémon")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(10)
            }

            
            if viewModel.isLoading {
                ProgressView("Carregando...")
                    .padding()
            } else if viewModel.hasError {
                Text("Erro: \(viewModel.errorMessage)")
                    .foregroundColor(.red)
                    .padding()
            } else if let pokemon = viewModel.data {
                VStack {
                    Text(pokemon.name)
                        .font(.title)
                        .padding()

                    Text("ID: \(pokemon.id)")
                    Text("Altura: \(pokemon.height) decímetros")
                    Text("Peso: \(pokemon.weight) hectogramas")
                    if let types = viewModel.data?.types {
                        ForEach(types, id: \.slot) { typeEntry in
                            Text(typeEntry.type.name.capitalized)
                                .padding(6)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(8)
                        }
                    }


                    AsyncImage(url: URL(string: pokemon.imageUrl)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image.resizable().scaledToFit().frame(width: 200, height: 200)
                        case .failure:
                            Text("Imagem não disponível")
                        @unknown default:
                            EmptyView()
                        }
                    }
                }
                .padding()
            } else {
                Text("Digite um nome ou ID de Pokémon para buscar.")
                    .padding()
            }
        }
        .padding()
    }

   
    func buscarPokemon() {
       
        if let pokemonId = Int(pokemonQuery) {
           
            Task {
                await viewModel.fetchDataById(id: pokemonId)
            }
        } else {
           
            Task {
                await viewModel.fetchDataByName(name: pokemonQuery.lowercased())
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
