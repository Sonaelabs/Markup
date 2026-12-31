//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct InvokerAttributeTests {

	@Test func renderPopoverTarget() {
		expect(button(.popover(target: "menu")) {}, #"<button popovertarget="menu"></button>"#)
		expect(input(.popover(target: "menu")), #"<input popovertarget="menu">"#)
	}

	@Test func renderPopoverAction() {
		expect(button(.popover(action: .toggle)) {}, #"<button popovertargetaction="toggle"></button>"#)
		expect(button(.popover(action: .show)) {}, #"<button popovertargetaction="show"></button>"#)
		expect(button(.popover(action: .hide)) {}, #"<button popovertargetaction="hide"></button>"#)
		expect(input(.popover(action: .hide)), #"<input popovertargetaction="hide">"#)
	}

	@Test func renderCommand() {
		expect(button(.command(.showModal)) {}, #"<button command="show-modal"></button>"#)
		expect(button(.command(.requestClose)) {}, #"<button command="request-close"></button>"#)
		expect(button(.command(.close)) {}, #"<button command="close"></button>"#)
		expect(button(.command(.togglePopover)) {}, #"<button command="toggle-popover"></button>"#)
		expect(button(.command(.showPopover)) {}, #"<button command="show-popover"></button>"#)
		expect(button(.command(.hidePopover)) {}, #"<button command="hide-popover"></button>"#)
	}

	@Test func renderCustomCommand() {
		expect(button(.command(.custom("openMenu"))) {}, #"<button command="--openMenu"></button>"#)
		expect(button(.command(.toggleSidebar)) {}, #"<button command="--toggleSidebar"></button>"#)
	}

	@Test func commandEquality() {
		#expect(HTML.Command.close == .close)
		#expect(HTML.Command.close != .requestClose)
		#expect(HTML.Command.custom("a") == .custom("a"))
		#expect(HTML.Command.custom("a") != .custom("b"))
		#expect(HTML.Command.toggleSidebar == .custom("toggleSidebar"))
	}

	@Test func renderCommandFor() {
		expect(button(.commandFor("dialog")) {}, #"<button commandfor="dialog"></button>"#)
	}

	@Test func renderButtonType() {
		expect(button(.type(.submit)) {}, #"<button type="submit"></button>"#)
		expect(button(.type(.reset)) {}, #"<button type="reset"></button>"#)
		expect(button(.type(.button)) {}, #"<button type="button"></button>"#)
	}

	@Test func renderDialogInvoker() {
		expect(button(.type(.button), .command(.showModal), .commandFor("dialog")) { "Open" }, #"<button type="button" command="show-modal" commandfor="dialog">Open</button>"#)
	}
}

// MARK: -

extension HTML.Command {

	/// A custom command named after this property through `#function`.
	fileprivate static var toggleSidebar: Self {
		.custom()
	}
}
