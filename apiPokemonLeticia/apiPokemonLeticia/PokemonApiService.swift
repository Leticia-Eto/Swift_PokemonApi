//
//  PokemonApiService.swift
//  apiPokemonLeticia
//
//  Created by COTEMIG on 28/10/25.
//

import Foundation

enum PokemonAPIError: LocalizedError {
    case notFound
    case invalidResponse
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .notFound:
            return "Pokémon não encontrado. Tente outro nome ou ID."
        case .invalidResponse:
            return "Erro na resposta do servidor. Tente novamente."
        case .unknown(let error):
            return error.localizedDescription
        }
    }
}

class PokemonAPIService {
    let baseUrl = "https://pokeapi.co/api/v2/"
    
    // Buscar Pokémon pelo ID
    func fetchDataById(id: Int) async throws -> PokemonData {
        let url = URL(string: "\(baseUrl)pokemon/\(id)")!
        return try await fetchPokemon(from: url)
    }
    
    // Buscar Pokémon pelo nome
    func fetchDataByName(name: String) async throws -> PokemonData {
        let url = URL(string: "\(baseUrl)pokemon/\(name.lowercased())")!
        return try await fetchPokemon(from: url)
    }
    
    // Função auxiliar para evitar repetição de código
    private func fetchPokemon(from url: URL) async throws -> PokemonData {
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse else {
                throw PokemonAPIError.invalidResponse
            }
            
            switch httpResponse.statusCode {
            case 200:
                return try JSONDecoder().decode(PokemonData.self, from: data)
            case 404:
                throw PokemonAPIError.notFound
            default:
                throw PokemonAPIError.invalidResponse
            }
        } catch let error as PokemonAPIError {
            throw error
        } catch {
            throw PokemonAPIError.unknown(error)
        }
    }
}
