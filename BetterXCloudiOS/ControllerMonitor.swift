import Combine
import GameController
import Foundation

@MainActor
final class ControllerMonitor: ObservableObject {
    @Published private(set) var controllerName: String?

    private var observers: [NSObjectProtocol] = []

    init() {
        updateControllerName()

        observers.append(
            NotificationCenter.default.addObserver(
                forName: .GCControllerDidConnect,
                object: nil,
                queue: .main
            ) { [weak self] _ in
                Task { @MainActor in
                    self?.updateControllerName()
                }
            }
        )

        observers.append(
            NotificationCenter.default.addObserver(
                forName: .GCControllerDidDisconnect,
                object: nil,
                queue: .main
            ) { [weak self] _ in
                Task { @MainActor in
                    self?.updateControllerName()
                }
            }
        )
    }

    deinit {
        observers.forEach(NotificationCenter.default.removeObserver)
    }

    private func updateControllerName() {
        controllerName = GCController.controllers().first?.vendorName ?? "Game controller"
    }
}
