import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!

    // Заголовки секций
    let sectionTitles = [
        "Favorite Movies 🎬",
        "Favorite Music 🎵",
        "Favorite Books 📚",
        "Favorite Courses 🎓"
    ]

    // Данные для таблицы (4 секции × 5 элементов)
    var allData: [[FavoriteItem]] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        // Создаем фон
        let background = UIImageView(frame: view.bounds)
        background.image = UIImage(named: "background1")
        background.contentMode = .scaleAspectFill
        background.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.insertSubview(background, at: 0)

        // Настраиваем таблицу
        tableView.delegate = self
        tableView.dataSource = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 120
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none

        // Регистрируем ячейку и header
        tableView.register(FavoriteCell.self, forCellReuseIdentifier: "FavoriteCell")
        tableView.register(
            SectionHeaderView.self,
            forHeaderFooterViewReuseIdentifier: SectionHeaderView.identifier
        )

        // Загружаем данные
        setupData()
    }

    // Данные для таблицы
    func setupData() {
        allData = [

            // Movies
            [
                FavoriteItem(title: "Parasite", subtitle: "2019 • Bong Joon-ho",
                             review: "Amazing storytelling with brilliant social commentary.", imageName: "movie1"),
                FavoriteItem(title: "Now You See Me", subtitle: "2013 • Louis Leterrier",
                             review: "Mind-blowing illusions and twists.", imageName: "movie2"),
                FavoriteItem(title: "Hachiko: A Dog's Story", subtitle: "2009 • Lasse Hallström",
                             review: "Heartwarming tale of loyalty.", imageName: "movie3"),
                FavoriteItem(title: "Seven Pounds", subtitle: "2008 • Gabriele Muccino",
                             review: "A profound story about humanity and redemption.", imageName: "movie4"),
                FavoriteItem(title: "Joy", subtitle: "2015 • David O. Russell",
                             review: "Inspirational story of perseverance.", imageName: "movie5")
            ],

            // Music
            [
                FavoriteItem(title: "Adele – Someone Like You", subtitle: "2011 • Pop/Ballad",
                             review: "Heartfelt and touching song about love and loss.", imageName: "music1"),
                FavoriteItem(title: "Coldplay – Fix You", subtitle: "2005 • Rock/Alternative",
                             review: "Uplifting and comforting.", imageName: "music2"),
                FavoriteItem(title: "Ed Sheeran – Thinking Out Loud", subtitle: "2014 • Pop/Romance",
                             review: "Perfect song about eternal love.", imageName: "music3"),
                FavoriteItem(title: "Jeff Buckley – Hallelujah", subtitle: "1994 • Folk/Rock",
                             review: "Incredibly moving and emotional.", imageName: "music4"),
                FavoriteItem(title: "Lady Gaga & Bradley Cooper – Shallow", subtitle: "2018 • Pop/Soundtrack",
                             review: "Powerful song about self-discovery and love.", imageName: "music5")
            ],

            // Books
            [
                FavoriteItem(title: "Influence: The Psychology of Persuasion", subtitle: "Robert Cialdini • Psychology",
                             review: "Reveals how people influence each other.", imageName: "book1"),
                FavoriteItem(title: "Sherlock Holmes", subtitle: "Arthur Conan Doyle • Detective",
                             review: "Brilliant detective mysteries.", imageName: "book2"),
                FavoriteItem(title: "Pride and Prejudice", subtitle: "Jane Austen • Romance",
                             review: "Wonderful story about love and society.", imageName: "book3"),
                FavoriteItem(title: "Thinking, Fast and Slow", subtitle: "Daniel Kahneman • Psychology",
                             review: "Insightful dive into human thinking.", imageName: "book4"),
                FavoriteItem(title: "The Girl with the Dragon Tattoo", subtitle: "Stieg Larsson • Detective/Thriller",
                             review: "Exciting plot with unexpected twists.", imageName: "book5")
            ],

            // Courses
            [
                FavoriteItem(title: "UI/UX Design", subtitle: "Design & Interface",
                             review: "Loved creating intuitive interfaces.", imageName: "course1"),
                FavoriteItem(title: "Database Systems", subtitle: "SQL & Relational Models",
                             review: "Practical and useful for organizing data.", imageName: "course2"),
                FavoriteItem(title: "iOS Development", subtitle: "UIKit",
                             review: "Fun and engaging! Learned to build apps.", imageName: "course3"),
                FavoriteItem(title: "Web Development", subtitle: "HTML, CSS, JavaScript",
                             review: "Loved seeing code transform into сайт.", imageName: "course4"),
                FavoriteItem(title: "Principles of Programming (Python)", subtitle: "Python Fundamentals",
                             review: "Great course to build logic and problem-solving skills.", imageName: "course5")
            ]
        ]
    }

    // UITableView DataSource

    func numberOfSections(in tableView: UITableView) -> Int {
        return allData.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return allData[section].count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "FavoriteCell", for: indexPath) as! FavoriteCell
        let item = allData[indexPath.section][indexPath.row]
        cell.configure(with: item)
        return cell
    }

    // Section Headers

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: SectionHeaderView.identifier) as! SectionHeaderView
        header.titleLabel.text = sectionTitles[section]
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }
}
