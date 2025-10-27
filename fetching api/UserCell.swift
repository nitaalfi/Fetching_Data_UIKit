// MARK: - Cara menyambungkan IBOutlet di Interface Builder (Storyboard/XIB)
// 1. Pastikan file XIB/Storyboard untuk cell ini memiliki kelas `UserCell` pada Identity Inspector.
// 2. Pilih label untuk nama, alamat, dan telepon di canvas.
// 3. Buka Connections Inspector (ikon panah di kanan atas).
// 4. Seret dari lingkaran kosong di samping `nameLabel`, `addressLabel`, `phoneLabel` ke masing-masing UILabel di canvas.
// 5. Pastikan `reuseIdentifier` di Attributes Inspector adalah "UserCell" (atau gunakan `UserCell.reuseIdentifier`).

import UIKit

class UserCell: UITableViewCell {
    static let reuseIdentifier = "UserCell"

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var phoneLabel: UILabel!

//    override func awakeFromNib() {
//        super.awakeFromNib()
//        // Initial setup to ensure labels are in a known state
//        nameLabel.text = nil
//        addressLabel.text = nil
//        phoneLabel.text = nil
//    }
//
//    override func prepareForReuse() {
//        super.prepareForReuse()
//        // Reset content to avoid showing stale data during reuse
//        nameLabel.text = nil
//        addressLabel.text = nil
//        phoneLabel.text = nil
//    }

    func configure(user: User) {
        // Safely assign values; show placeholders if needed
        nameLabel.text = user.name.isEmpty ? "-" : user.name
        addressLabel.text = user.address.isEmpty ? "-" : user.address
        phoneLabel.text = user.phone.isEmpty ? "-" : user.phone
//      nameLabel.text = user.address.isEmpty ? "" : user.address 
    }
}
