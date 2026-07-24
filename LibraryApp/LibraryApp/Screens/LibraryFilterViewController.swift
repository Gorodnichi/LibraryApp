
import UIKit

class LibraryFilterViewController: UIViewController {
    
    private let filters = LibraryFilter.allCases
    
    private let library: Library
    
    var onChanged: (() -> Void)?  // Замыкания которое будет вызванно потом
    
    private lazy var  tableView: UITableView = {
        let tb = UITableView()
        tb.dataSource = self
        tb.delegate = self
        tb.translatesAutoresizingMaskIntoConstraints = false
        
        return tb
    }()
    
    init(library: Library) {
        self.library = library
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstraint()
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "id")
    }
    
    private func setupConstraint() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
}

extension LibraryFilterViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        filters.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "id", for: indexPath)

        var content = cell.defaultContentConfiguration() // Ячейка по дефолту

        if indexPath.row < filters.count {
            content.text = filters[indexPath.row].title
        } else {
            content.text = "Сброс"
            content.textProperties.color = .systemRed
        }

        cell.contentConfiguration = content

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        if indexPath.row < filters.count {
            let filter = filters[indexPath.row]
            library.filter(by: filter)
        } else {
            library.resetFilter()
        }

        onChanged?()
        dismiss(animated: true)
    }
}
