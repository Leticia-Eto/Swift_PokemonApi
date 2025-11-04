import Foundation

class PokemonViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var data: PokemonData?  //  uma lista
    @Published var hasError = false
    @Published var errorMessage = ""

    let apiService = PokemonAPIService()

    // Função para buscar Pokémon pelo ID
    func fetchDataById(id: Int) async {
        isLoading = true
        hasError = false
        errorMessage = ""
        do {
            data = try await apiService.fetchDataById(id: id)
        } catch {
            hasError = true
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    // Função para buscar Pokémon pelo nome
    func fetchDataByName(name: String) async {
        isLoading = true
        hasError = false
        errorMessage = ""
        do {
            data = try await apiService.fetchDataByName(name: name)
        } catch {
            hasError = true
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
