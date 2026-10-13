import UIKit

final class BookCell: UITableViewCell {
    
    static let indefecation = "BookCell"
    
    private let generLabel: UILabel = {
        let gl = UILabel()
        gl.font = .systemFont(ofSize: 30)
        gl.textAlignment = .center
        gl.translatesAutoresizingMaskIntoConstraints = false
        
        return gl
    }()
    
    private let titleLabel: UILabel = {
        let tl = UILabel()
        tl.numberOfLines = 2
        tl.font = .systemFont(ofSize: 18)
        tl.translatesAutoresizingMaskIntoConstraints = false
        
        return tl
    }()
    
    private let autorLabel: UILabel = {
        let al = UILabel()
        al.numberOfLines = 1
        al.font = .systemFont(ofSize: 14)
        al.textColor = .secondaryLabel
        al.translatesAutoresizingMaskIntoConstraints = false
        
        return al
    }()
    
    private let pageCountLabel: UILabel = {
        let pl = UILabel()
        pl.numberOfLines = 1
        pl.font = .systemFont(ofSize: 13)
        pl.textColor = .secondaryLabel
        pl.translatesAutoresizingMaskIntoConstraints = false
        
        return pl
    }()
    
    private let ratingLabel: UILabel = {
        let rl = UILabel()
        rl.numberOfLines = 1
        rl.font = .systemFont(ofSize: 13)
        rl.textColor = .secondaryLabel
        rl.translatesAutoresizingMaskIntoConstraints = false
        
        return rl
    }()
    
    private let availabilityLabel: UILabel = {
        let al = UILabel()
        al.font = .systemFont(ofSize: 13, weight: .semibold)
        al.textColor = .secondaryLabel
        al.textAlignment = .right
        
        al.translatesAutoresizingMaskIntoConstraints = false
        
        return al
    }()
    
    private let horizontalStack: UIStackView = {
        let hs = UIStackView()
        hs.axis = .horizontal
        hs.spacing = 8
        hs.translatesAutoresizingMaskIntoConstraints = false
        return hs
    }()
    
    private let verticalStack: UIStackView = {
        let vs = UIStackView()
        vs.axis = .vertical
        vs.spacing = 4
        vs.alignment = .leading
        vs.translatesAutoresizingMaskIntoConstraints = false
        
        return vs
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier reuseIndentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIndentifier)
        
        setupUI()
        setupConstraint()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with book: Book) {
        generLabel.text = book.genre.emoji
        titleLabel.text = book.title
        autorLabel.text = "Автор:\(book.author.name), \(book.author.age) лет"
        ratingLabel.text = "\(book.genre.title) * \(book.pageCount) стр. * рейтинг \(String(format: "%.1f", book.rating))"
        availabilityLabel.text = book.isAvailable ? "Доступна" : "Выдана"
        availabilityLabel.textColor = book.isAvailable ? .systemGreen : .systemRed // Тернарный оператор - то же самое что if ;;;;
    }
    
    private func setupUI() {
        contentView.addSubview(horizontalStack)
        horizontalStack.addArrangedSubview(generLabel)
        horizontalStack.addArrangedSubview(verticalStack)
        horizontalStack.addArrangedSubview(availabilityLabel)
        
        verticalStack.addArrangedSubview(titleLabel)
        verticalStack.addArrangedSubview(autorLabel)
        verticalStack.addArrangedSubview(ratingLabel)
    }
    
    private func setupConstraint() {
        NSLayoutConstraint.activate([
            horizontalStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            horizontalStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            horizontalStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            horizontalStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            generLabel.widthAnchor.constraint(equalToConstant: 44),
            availabilityLabel.widthAnchor.constraint(equalToConstant: 80),
        ])
    }
}
