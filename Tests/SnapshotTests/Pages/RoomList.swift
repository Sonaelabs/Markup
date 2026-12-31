//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import SVG

/// A page with a table and an inline SVG icon.
struct RoomList: Component {

	private let rooms = [
		Room(id: 1, name: "Garden Room", beds: 2, note: "Ground floor"),
		Room(id: 2, name: "Attic & Terrace", beds: 4, note: nil),
		Room(id: 3, name: "Cellar", beds: 1, note: "Ceiling < 2 m"),
	]

	var content: some HTML.Node {
		Doctype()
		html(.lang("en")) {
			head {
				meta(.charset(.utf8))
				title { "Rooms" }
				link(.rel(.stylesheet), .href("/styles.css"))
			}
			body {
				header {
					a(.href("/"), .class("logo")) {
						svg(.class("icon"), .width(24), .height(24), .viewBox(0, 0, 24, 24), .fill(.none), .stroke(.currentColor), .stroke(width: 1.5)) {
							title { "Home" }
							path(.d("M3 11 12 3l9 8v10H3z"))
							rect(.x(9.5), .y(14), .width(5), .height(7), .rx(0.5))
							circle(.cx(12), .cy(10), .r(1.5))
						}
						span { "Rooms" }
					}
				}
				main {
					table {
						caption { "All rooms" }
						thead {
							tr {
								th(.scope(.col), .aria.sort(.ascending)) { "Number" }
								th(.scope(.col)) { "Room" }
								th(.scope(.col)) { "Beds" }
								th(.scope(.col)) { "Note" }
							}
						}
						tbody {
							ForEach(rooms) { room in
								tr(.id(.init(rawValue: "room-\(room.id)"))) {
									td { "\(room.id)" }
									th(.scope(.row)) {
										a(.href("/rooms/\(room.id)?view=week&sort=asc")) { room.name }
									}
									td { "\(room.beds)" }
									td {
										if let note = room.note {
											note
										} else {
											"–"
										}
									}
								}
							}
						}
						tfoot {
							tr {
								td(.colSpan(4)) { "\(rooms.count) rooms" }
							}
						}
					}
				}
			}
		}
	}
}

// MARK: -

private struct Room: Sendable {
	let id: Int
	let name: String
	let beds: Int
	let note: String?
}
