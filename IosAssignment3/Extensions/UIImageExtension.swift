//
//  UIImageExtension.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-14.
//

import UIKit

// Adds helper methods for saving and loading
// images from the app's Documents directory.
extension UIImage {

    // Returns the URL of the app's Documents directory.
    // This is where user-generated files can be stored
    // and persisted between app launches.
    static var documentsDirectory: URL {
        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!
    }

    // Saves the image to the Documents directory
    // using the provided file name.
    func save(fileName: String) {

        // Converts the image into JPEG data.
        // Returns if the conversion fails.
        guard let data =
            jpegData(compressionQuality: 0.8)
        else {
            return
        }

        // Creates the full file path by appending
        // the file name to the Documents directory.
        let url =
        Self.documentsDirectory
            .appendingPathComponent(fileName)

        // Writes the image data to disk.
        // The try? ignores any write errors.
        try? data.write(to: url)
    }

    // Loads an image from the Documents directory
    // using the provided file name.
    static func load(
        fileName: String
    ) -> UIImage? {

        // Creates the full file path for
        // the requested image.
        let url =
        documentsDirectory
            .appendingPathComponent(fileName)

        // Attempts to read the image data.
        // Returns nil if the file cannot be found.
        guard let data =
            try? Data(contentsOf: url)
        else {
            return nil
        }

        // Creates and returns a UIImage
        // from the loaded data.
        return UIImage(data: data)
    }
}
