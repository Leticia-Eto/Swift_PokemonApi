import Foundation

// armazenar os dados do Pokémon
struct PokemonData: Identifiable, Codable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let sprites: Sprites
    let abilities: [Ability]
    let baseExperience: Int
    let cries: Cries
    let forms: [Form]
    let gameIndices: [GameIndex]
    let types: [PokemonType]

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case height
        case weight
        case sprites
        case abilities
        case baseExperience = "base_experience"
        case cries
        case forms
        case gameIndices = "game_indices"
        case types
    }

    struct Sprites: Codable {
        let frontDefault: String
        enum CodingKeys: String, CodingKey {
            case frontDefault = "front_default"
        }
    }

    struct Ability: Codable {
        let ability: AbilityDetail
        let isHidden: Bool
        let slot: Int

        enum CodingKeys: String, CodingKey {
            case ability
            case isHidden = "is_hidden"
            case slot
        }

        struct AbilityDetail: Codable {
            let name: String
            let url: String
        }
    }

    struct Cries: Codable {
        let latest: String
        let legacy: String
    }

    struct Form: Codable {
        let name: String
        let url: String
    }

    struct GameIndex: Codable {
        let gameIndex: Int
        let version: Version
        enum CodingKeys: String, CodingKey {
            case gameIndex = "game_index"
            case version
        }
        struct Version: Codable {
            let name: String
            let url: String
        }
    }
    struct PokemonType: Codable {
            let slot: Int
            let type: TypeDetail

            struct TypeDetail: Codable {
                let name: String
                let url: String
            }
        }

    var imageUrl: String {
        sprites.frontDefault
    }
}
