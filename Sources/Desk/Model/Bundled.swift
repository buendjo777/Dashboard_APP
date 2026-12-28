import Foundation

/// The files that travel with Desk: inside `Desk.app`, or in the repo when it is tested or run with `swift run`.
/// A release only looks in the app, so the download does not carry the folder names of the Mac it was built on.
enum Bundled {
    static func url(_ name: String, inRepo path: String) -> URL {
        let bundled = (Bundle.main.resourceURL ?? Bundle.main.bundleURL).appendingPathComponent(name)
        #if DEBUG
        if !FileManager.default.fileExists(atPath: bundled.path) {
            // Sources/Desk/Model/Bundled.swift → the repo root.
            return URL(fileURLWithPath: #filePath)
                .deletingLastPathComponent().deletingLastPathComponent()
                .deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent(path)
        }
        #endif
        return bundled
    }
}
