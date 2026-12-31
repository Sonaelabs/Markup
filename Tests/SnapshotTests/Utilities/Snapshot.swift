//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Foundation
import HTML
import Testing

/// Expects the component to render exactly the bytes stored in `Snapshots/<name>.html`.
///
/// Run `UPDATE_SNAPSHOTS=1 swift test --filter SnapshotTests` to write the files instead of comparing them.
func expectSnapshot(_ component: some Component<some HTML.Node>, named name: String, sourceLocation: SourceLocation = #_sourceLocation) throws {
	let folder = URL(filePath: #filePath)
		.deletingLastPathComponent()
		.deletingLastPathComponent()
		.appending(path: "Snapshots", directoryHint: .isDirectory)

	let file = folder.appending(path: "\(name).html")
	let rendered = Data(component.content.write().utf8)

	if ProcessInfo.processInfo.environment["UPDATE_SNAPSHOTS"] == "1" {
		try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
		try rendered.write(to: file)
		return
	}

	let updateHint = "`UPDATE_SNAPSHOTS=1 swift test --filter SnapshotTests`"

	guard FileManager.default.fileExists(atPath: file.path) else {
		Issue.record("The snapshot `\(name).html` is missing. Create it with \(updateHint).", sourceLocation: sourceLocation)
		return
	}

	let stored = try Data(contentsOf: file)

	guard rendered != stored else {
		return
	}

	let offset = zip(rendered, stored).prefix { $0 == $1 }.count

	Issue.record("""
		The output differs from the snapshot `\(name).html` at byte \(offset).
		Snapshot: \(excerpt(of: stored, around: offset))
		Output:   \(excerpt(of: rendered, around: offset))
		If the change is intended, update the snapshots with \(updateHint).
		""", sourceLocation: sourceLocation)
}

// MARK: -

/// The part of the data around the offset, short enough to read in a test failure.
private func excerpt(of data: Data, around offset: Int) -> String {
	let start = max(offset - 60, 0)
	let end = min(offset + 60, data.count)
	let text = String(decoding: data[start..<end], as: UTF8.self)
	return (start > 0 ? "…" : "") + text + (end < data.count ? "…" : "")
}
