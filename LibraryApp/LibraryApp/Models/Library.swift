import UIKit

enum LibraryFilter: CaseIterable { // CaseIterable - нужен для того чтоб мы могли обратться к нему как к массиву
    case byGenre
    case byAvailable
    case byMostPopular
    case byPages
    case reset
    
    var title: String {
        switch self {
        case .byGenre:
            "По жанру"
        case .byAvailable:
            "Только доступные"
        case .byMostPopular:
            "По популярности"
        case .byPages:
            "До 500 страниц"
        case .reset:
            "Сбросить"
        }
    }
    
    var colour: UIColor {
        switch self {
        case .byAvailable, .byGenre, .byMostPopular, .byPages:
            return .blue
            
        case .reset:
            return .red
        }
    }
}
    final class Library {
        
        let name: String
        
        var books: [Book]
        
        private let allBooks: [Book] // НЕ изменяемый источник данных
        
        init(name: String, books: [Book]) {
            self.name = name
            self.books = books
            self.allBooks = books
        }
        
        func filter(by filter: LibraryFilter) {
            switch filter {
            case .byGenre:
                books(of: .fantasy)
            case .byAvailable:
                availableBooks()
            case .byMostPopular:
                mostPopularBook()
            case .byPages:
                pagesCount(pages: 500)
            case .reset:
                resetFilter()
            }
        }
        
        private func resetFilter() {
            books = allBooks
        }
        
        // Фильтр по жанрам
        private func books(of genre: BookGenre) {
            books = allBooks.filter { $0.genre == genre }
        }
        
        // Фильтр по доступности
        private func availableBooks() {
            books =  allBooks.filter { $0.isAvailable == true}
        }
        
        // Фильтр по популярности
        private func mostPopularBook() {
            let sorted = allBooks.sorted { $0.rating > $1.rating }
            books.removeAll()
            
            if let first = sorted.first {
                books.append(first)
            }
        }
        
        private func pagesCount(pages: Int) {
            books = allBooks.filter { $0.pageCount <= pages }
        }
    }

