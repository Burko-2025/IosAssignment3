//
//  PhotoRequirmentView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-07.
//

import SwiftUI

struct PhotoRequirementView: View {

    let item: HuntItem
    let onPhotoTaken: () -> Void

    @Environment(\.dismiss) private var dismiss

    @State private var showCamera = false
    @State private var image: UIImage?

    var body: some View {

        VStack(spacing: 20) {

            Image(systemName: "camera.fill")
                .font(.system(size: 80))

            Text("Photo Required")
                .font(.largeTitle)

            Text(
                "Take a photo of \(item.businessName) before submitting."
            )
            .multilineTextAlignment(.center)

            Button("Open Camera") {

                showCamera = true
            }
            .buttonStyle(.borderedProminent)

            if image != nil {

                Button("Submit Item") {

                    onPhotoTaken()

                    dismiss()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .sheet(isPresented: $showCamera) {

            CameraPicker(image: $image)
        }
    }
}
#Preview {

    PhotoRequirementView(
        item: HuntItem(
            businessName: "Main Street Books",
            clue: "Look for shelves filled with adventures and stories."
        )
    ) {

        print("Photo submitted")
    }
}
