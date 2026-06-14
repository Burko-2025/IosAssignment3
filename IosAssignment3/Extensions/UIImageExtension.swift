//
//  UIImageExtension.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-14.
//

import UIKit

extension UIImage {

    static var documentsDirectory: URL {
        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!
    }

    func save(fileName: String) {

        guard let data =
            jpegData(compressionQuality: 0.8)
        else {
            return
        }

        let url =
        Self.documentsDirectory
            .appendingPathComponent(fileName)

        try? data.write(to: url)
    }

    static func load(
        fileName: String
    ) -> UIImage? {

        let url =
        documentsDirectory
            .appendingPathComponent(fileName)

        guard let data =
            try? Data(contentsOf: url)
        else {
            return nil
        }

        return UIImage(data: data)
    }
}
