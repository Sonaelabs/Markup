//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing

struct SnapshotTests {

	@Test func renderBookingForm() throws {
		try expectSnapshot(BookingForm(), named: "booking-form")
	}

	@Test func renderRoomList() throws {
		try expectSnapshot(RoomList(), named: "room-list")
	}
}
