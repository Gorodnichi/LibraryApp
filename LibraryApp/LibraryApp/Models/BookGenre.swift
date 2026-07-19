import UIKit

enum BookGenre {
    case fantasy
    case detective
    case romance
    case biography
    case history
    case horror
    
    var emoji: String {
        
        switch self {
            
        case .fantasy:
            return "🧙🏻‍♂️"
        case .detective:
            return "🕵🏻‍♂️"
        case .romance:
            return "👰🏼"
        case .biography:
            return "👨🏻‍🚀"
        case .history:
            return "👨🏻‍🏫"
        case .horror:
            return "🧟‍♂️"
        }
    }
    
    var title: String {
        switch self {
        case .fantasy:
            return "Фэнтази"
        case .detective:
            return "Дэтектив"
        case .romance:
            return "Роман"
        case .biography:
            return "Биография"
        case .history:
            return "История"
        case .horror:
            return "Ужасы"
        }
    }
}

struct Author {
    
    let name: String
    
    let birthYear: Int
    
    var age: Int {
        return 2026 - birthYear
    }
}

struct Book {
    
    let title: String
    
    let author: Author
    
    let genre: BookGenre
    
    let pageCount: Int
    
    let rating: Double
    
    var isAvailable: Bool // Доступность книги
    
    mutating func markAsBorrowed() {
        isAvailable.self = false
    }
}
  

