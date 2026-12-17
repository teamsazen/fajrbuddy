import SwiftUI

/// Go to the sink or tap, where wudu is made, and take a photo of it.
struct PhotoChallengeView: View {
    let onComplete: () -> Void

    @State private var isShowingCamera = false
    @State private var isChecking = false
    @State private var wasRejected = false
    @State private var attempts = 0

    private var hasCamera: Bool { UIImagePickerController.isSourceTypeAvailable(.camera) }

    var body: some View {
        VStack(spacing: Theme.cardSpacing) {
            Image(systemName: "drop.fill")
                .font(.system(.largeTitle).scaled(by: 2))
                .foregroundStyle(.tint)
                .accessibilityHidden(true)
            Text("Go to a sink or tap and take a photo of it.")
                .font(.title3)
                .multilineTextAlignment(.center)
            if wasRejected {
                Text("That doesn’t look like a sink or tap. Get closer and try again.")
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .shake(on: attempts)
            }
            if isChecking {
                ProgressView("Checking the photo…")
            } else if hasCamera {
                Button("Open Camera", systemImage: "camera.fill", action: openCamera)
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
            } else {
                Text("This iPhone has no camera available.")
                    .foregroundStyle(.secondary)
                Button("Skip", action: onComplete)
                    .buttonStyle(.bordered)
            }
        }
        .frame(maxWidth: .infinity)
        .fullScreenCover(isPresented: $isShowingCamera) {
            CameraPicker(onPhoto: check)
                .ignoresSafeArea()
        }
        .sensoryFeedback(.error, trigger: attempts)
    }

    private func openCamera() {
        isShowingCamera = true
    }

    private func check(_ photo: UIImage) {
        isChecking = true
        Task {
            let accepted = await PhotoChecker.isWuduSpot(photo)
            isChecking = false
            if accepted {
                onComplete()
            } else {
                wasRejected = true
                attempts += 1
            }
        }
    }
}
