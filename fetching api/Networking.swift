//
//  Networking.swift
//  fetching api
//
//  Created by iCodeWave Community on 07/10/25.
//
import Foundation
import Alamofire
import SwiftyJSON

final class Networking {
  func ambilUser() async -> [User] {
    do {
      let data = try await AF.request("https://dummyjson.com/users")
        .validate()
        .serializingData()
        .value
      let json = JSON(data)
      let usersArray = json["users"].arrayValue
      let daftarUser: [User] = usersArray.map { item in
        User(
          name: item["firstName"].stringValue + " " + item["lastName"].stringValue,
          address: item["address"]["city"].stringValue,
          phone: item["phone"].stringValue
        )
      }
      print("DAFTAR USER:", daftarUser)
      return daftarUser
    } catch {
      print("Gagal ambil user:", error)
      return []
    }
  }
}

