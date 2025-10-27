//
//  ViewController.swift
//  fetching api
//
//  Created by iCodeWave Community on 07/10/25.
//

import UIKit
import Alamofire
import SwiftyJSON

class ViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    private var users: [User] = []
    let network = Networking()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Users" //ghgahx
        // If using a prototype cell in storyboard, ensure its reuse identifier is set to "UserCell"
        tableView.dataSource = self
        tableView.delegate = self

        Task { [weak self] in
            guard let self else { return }
            let data = await network.ambilUser()
            self.users = data
            await MainActor.run {
                self.tableView.reloadData()
            }
        }
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: UserCell.reuseIdentifier, for: indexPath) as? UserCell else {
            return UITableViewCell()
        }
        let user = users[indexPath.row]
        cell.configure(user: user)
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
