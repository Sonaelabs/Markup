//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct TableAttributeTests {

	@Test func renderSpans() {
		expect(td(.colSpan(2)) {}, #"<td colspan="2"></td>"#)
		expect(th(.colSpan(2)) {}, #"<th colspan="2"></th>"#)
		expect(td(.rowSpan(3)) {}, #"<td rowspan="3"></td>"#)
		expect(th(.rowSpan(3)) {}, #"<th rowspan="3"></th>"#)
	}

	@Test func renderHeaders() {
		expect(td(.headers("name")) {}, #"<td headers="name"></td>"#)
		expect(td(.headers(["name", "date"])) {}, #"<td headers="name date"></td>"#)
		expect(td(.headers("name", "date")) {}, #"<td headers="name date"></td>"#)
		expect(th(.headers("group")) {}, #"<th headers="group"></th>"#)
	}

	@Test func renderColumnSpan() {
		expect(col(.span(2)), #"<col span="2">"#)
		expect(colgroup(.span(3)) {}, #"<colgroup span="3"></colgroup>"#)
	}

	@Test func renderScope() {
		expect(th(.scope(.row)) {}, #"<th scope="row"></th>"#)
		expect(th(.scope(.col)) {}, #"<th scope="col"></th>"#)
		expect(th(.scope(.rowgroup)) {}, #"<th scope="rowgroup"></th>"#)
		expect(th(.scope(.colgroup)) {}, #"<th scope="colgroup"></th>"#)
	}

	@Test func renderAbbr() {
		expect(th(.abbr("Dur.")) { "Duration" }, #"<th abbr="Dur.">Duration</th>"#)
	}

	@Test func renderTable() {
		let test = table {
			thead {
				tr {
					th(.id("room"), .scope(.col)) { "Room" }
					th(.id("date"), .scope(.col)) { "Date" }
				}
			}
			tbody {
				tr {
					td(.headers("room")) { "A" }
					td(.headers("date"), .colSpan(2)) { "Mon" }
				}
			}
		}

		expect(test, #"<table><thead><tr><th id="room" scope="col">Room</th><th id="date" scope="col">Date</th></tr></thead><tbody><tr><td headers="room">A</td><td headers="date" colspan="2">Mon</td></tr></tbody></table>"#)
	}
}
