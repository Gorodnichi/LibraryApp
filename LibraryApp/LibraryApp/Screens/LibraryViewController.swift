
import UIKit

class ViewController: UIViewController {
    
    private let library = Library(
        name: "Библиотека им. Пушкин А.С",
        books: [
            Book(title: "Lord of Rings", author: Author(name: "John Ronald Reuel Tolkien", birthYear: 1900), genre: .fantasy, pageCount: 300, rating: 4.9, isAvailable: false),
            Book(title: "Sherlock Holmes", author: Author(name: "Artur Conan Doyle", birthYear: 1892), genre: .detective, pageCount: 500, rating: 4.7, isAvailable: true),
        Book(title: "HarryPotter", author: Author(name: "Joanne Rowling", birthYear: 1999), genre: .fantasy, pageCount: 600, rating: 5.0, isAvailable: true),
        Book(title: "Don Quixote", author: Author(name: "Miguel de Cervantes", birthYear: 1605), genre: .romance, pageCount: 1200, rating: 4.8, isAvailable: true),
        Book(title: "The Diary of a Young Girl", author:  Author(name: "Anna Franc", birthYear: 1952), genre: .biography, pageCount: 450, rating: 4.6, isAvailable: true),
        Book(title: "Tale of Bygone Years", author:  Author(name: "Nestor the Chronicler", birthYear: 1113), genre: .history, pageCount: 1500, rating: 4.5, isAvailable: false),
        Book(title: "IT", author:Author(name: "Stiven King", birthYear: 1981), genre: .horror, pageCount: 530, rating: 5.0, isAvailable: true)
    ]
    )
    private lazy var tableView: UITableView = {
        let tb = UITableView()
        tb.translatesAutoresizingMaskIntoConstraints = false
        tb.dataSource = self
        
        return tb
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstaint()
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        tableView.register(BookCell.self, forCellReuseIdentifier: BookCell.indefecation)
        
        title = library.name // Тайтл по середине (вообще есть nitle с лева с право и в середине )
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Фильтр", style: .plain, target: self, action: #selector(didTapAction))
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Сбросить", style: .plain, target: self, action: #selector(resetFilters))
    }
    
    @objc func resetFilters() {
        library.resetFilter()
        tableView.reloadData()
    }
    
    @objc func didTapAction() {
        let vc = LibraryFilterViewController(library: library)
        
        vc.onChanged = { [weak self] in
            self?.tableView.reloadData()
        }
        
        if let sheet = vc.sheetPresentationController { // sheet - шторка - данный метод для настройки высоты шторки
            sheet.detents = [.medium(), .large()] // Говорим что шторка будет от средней к большой
            sheet.prefersGrabberVisible = true // Grabber - это полосочка для красоты на шторке
        }
        present(vc, animated: true)
    }
    
    private func setupConstaint() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
}

extension ViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return library.books.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: BookCell.indefecation , for: indexPath) as? BookCell else { return UITableViewCell()
        }
        
        cell.configure(with: library.books[indexPath.row])
        return cell
        
    }
}
