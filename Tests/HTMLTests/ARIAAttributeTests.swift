//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct ARIAAttributeTests {

	@Test func renderRole() {
		expect(div(.role(.alert)) {}, #"<div role="alert"></div>"#)
		expect(div(.role(.alertdialog)) {}, #"<div role="alertdialog"></div>"#)
		expect(div(.role(.button)) {}, #"<div role="button"></div>"#)
		expect(div(.role(.checkbox)) {}, #"<div role="checkbox"></div>"#)
		expect(div(.role(.columnheader)) {}, #"<div role="columnheader"></div>"#)
		expect(div(.role(.combobox)) {}, #"<div role="combobox"></div>"#)
		expect(div(.role(.dialog)) {}, #"<div role="dialog"></div>"#)
		expect(div(.role(.grid)) {}, #"<div role="grid"></div>"#)
		expect(div(.role(.gridcell)) {}, #"<div role="gridcell"></div>"#)
		expect(div(.role(.group)) {}, #"<div role="group"></div>"#)
		expect(div(.role(.img)) {}, #"<div role="img"></div>"#)
		expect(div(.role(.link)) {}, #"<div role="link"></div>"#)
		expect(div(.role(.list)) {}, #"<div role="list"></div>"#)
		expect(div(.role(.listbox)) {}, #"<div role="listbox"></div>"#)
		expect(div(.role(.listitem)) {}, #"<div role="listitem"></div>"#)
		expect(div(.role(.menu)) {}, #"<div role="menu"></div>"#)
		expect(div(.role(.menuitem)) {}, #"<div role="menuitem"></div>"#)
		expect(div(.role(.menuitemcheckbox)) {}, #"<div role="menuitemcheckbox"></div>"#)
		expect(div(.role(.menuitemradio)) {}, #"<div role="menuitemradio"></div>"#)
		expect(div(.role(.navigation)) {}, #"<div role="navigation"></div>"#)
		expect(div(.role(.none)) {}, #"<div role="none"></div>"#)
		expect(div(.role(.option)) {}, #"<div role="option"></div>"#)
		expect(div(.role(.presentation)) {}, #"<div role="presentation"></div>"#)
		expect(div(.role(.progressbar)) {}, #"<div role="progressbar"></div>"#)
		expect(div(.role(.radio)) {}, #"<div role="radio"></div>"#)
		expect(div(.role(.radiogroup)) {}, #"<div role="radiogroup"></div>"#)
		expect(div(.role(.region)) {}, #"<div role="region"></div>"#)
		expect(div(.role(.row)) {}, #"<div role="row"></div>"#)
		expect(div(.role(.rowgroup)) {}, #"<div role="rowgroup"></div>"#)
		expect(div(.role(.rowheader)) {}, #"<div role="rowheader"></div>"#)
		expect(div(.role(.search)) {}, #"<div role="search"></div>"#)
		expect(div(.role(.separator)) {}, #"<div role="separator"></div>"#)
		expect(div(.role(.status)) {}, #"<div role="status"></div>"#)
		expect(div(.role(.switch)) {}, #"<div role="switch"></div>"#)
		expect(div(.role(.tab)) {}, #"<div role="tab"></div>"#)
		expect(div(.role(.tablist)) {}, #"<div role="tablist"></div>"#)
		expect(div(.role(.tabpanel)) {}, #"<div role="tabpanel"></div>"#)
		expect(div(.role(.tooltip)) {}, #"<div role="tooltip"></div>"#)
	}

	@Test func renderAtomicAndBusy() {
		expect(div(.aria.atomic(true)) {}, #"<div aria-atomic="true"></div>"#)
		expect(div(.aria.atomic(false)) {}, #"<div aria-atomic="false"></div>"#)
		expect(div(.aria.busy(true)) {}, #"<div aria-busy="true"></div>"#)
		expect(div(.aria.busy(false)) {}, #"<div aria-busy="false"></div>"#)
	}

	@Test func renderControls() {
		expect(button(.aria.controls("menu")) {}, #"<button aria-controls="menu"></button>"#)
		expect(button(.aria.controls(["menu", "panel"])) {}, #"<button aria-controls="menu panel"></button>"#)
		expect(button(.aria.controls("menu", "panel")) {}, #"<button aria-controls="menu panel"></button>"#)
	}

	@Test func renderCurrent() {
		expect(a(.aria.current(.page)) {}, #"<a aria-current="page"></a>"#)
		expect(a(.aria.current(.step)) {}, #"<a aria-current="step"></a>"#)
		expect(a(.aria.current(.location)) {}, #"<a aria-current="location"></a>"#)
		expect(a(.aria.current(.date)) {}, #"<a aria-current="date"></a>"#)
		expect(a(.aria.current(.time)) {}, #"<a aria-current="time"></a>"#)
		expect(a(.aria.current(.true)) {}, #"<a aria-current="true"></a>"#)
	}

	@Test func renderCurrentDroppedWhenFalseOrNil() {
		let unset: ARIA.Current? = nil

		expect(a(.aria.current(.false)) {}, "<a></a>")
		expect(a(.aria.current(unset)) {}, "<a></a>")
	}

	@Test func renderDescribedBy() {
		let present: HTML.Identifier? = "hint"
		let missing: HTML.Identifier? = nil

		expect(input(.aria.described(by: "hint")), #"<input aria-describedby="hint">"#)
		expect(input(.aria.described(by: ["hint", "error"])), #"<input aria-describedby="hint error">"#)
		expect(input(.aria.described(by: "hint", "error")), #"<input aria-describedby="hint error">"#)
		expect(input(.aria.described(by: present)), #"<input aria-describedby="hint">"#)
		expect(input(.aria.described(by: missing)), "<input>")
	}

	@Test func renderDescription() {
		expect(div(.aria.description("Opens a dialog")) {}, #"<div aria-description="Opens a dialog"></div>"#)
	}

	@Test func renderStateFlags() {
		expect(button(.aria.disabled) {}, #"<button aria-disabled="true"></button>"#)
		expect(div(.aria.hidden) {}, #"<div aria-hidden="true"></div>"#)
		expect(dialog(.aria.modal) {}, #"<dialog aria-modal="true"></dialog>"#)
	}

	@Test func renderHasPopup() {
		expect(button(.aria.hasPopup(.false)) {}, #"<button aria-haspopup="false"></button>"#)
		expect(button(.aria.hasPopup(.true)) {}, #"<button aria-haspopup="true"></button>"#)
		expect(button(.aria.hasPopup(.menu)) {}, #"<button aria-haspopup="menu"></button>"#)
		expect(button(.aria.hasPopup(.listbox)) {}, #"<button aria-haspopup="listbox"></button>"#)
		expect(button(.aria.hasPopup(.tree)) {}, #"<button aria-haspopup="tree"></button>"#)
		expect(button(.aria.hasPopup(.grid)) {}, #"<button aria-haspopup="grid"></button>"#)
		expect(button(.aria.hasPopup(.dialog)) {}, #"<button aria-haspopup="dialog"></button>"#)
		expect(button(.aria.hasPopup(true)) {}, #"<button aria-haspopup="true"></button>"#)
	}

	@Test func renderInvalid() {
		expect(input(.aria.invalid), #"<input aria-invalid="true">"#)
		expect(input(.aria.invalid(.true)), #"<input aria-invalid="true">"#)
		expect(input(.aria.invalid(.false)), #"<input aria-invalid="false">"#)
		expect(input(.aria.invalid(.grammar)), #"<input aria-invalid="grammar">"#)
		expect(input(.aria.invalid(.spelling)), #"<input aria-invalid="spelling">"#)
	}

	@Test func renderLabel() {
		expect(nav(.aria.label("Main")) {}, #"<nav aria-label="Main"></nav>"#)
		expect(nav(.aria.label(#"Say "hi" & bye"#)) {}, #"<nav aria-label="Say &quot;hi&quot; &amp; bye"></nav>"#)
	}

	@Test func renderLabelledBy() {
		expect(section(.aria.labelled(by: "title")) {}, #"<section aria-labelledby="title"></section>"#)
		expect(section(.aria.labelled(by: ["title", "subtitle"])) {}, #"<section aria-labelledby="title subtitle"></section>"#)
		expect(section(.aria.labelled(by: "title", "subtitle")) {}, #"<section aria-labelledby="title subtitle"></section>"#)
	}

	@Test func renderLive() {
		expect(div(.aria.live(.assertive)) {}, #"<div aria-live="assertive"></div>"#)
		expect(div(.aria.live(.polite)) {}, #"<div aria-live="polite"></div>"#)
		expect(div(.aria.live(.off)) {}, #"<div aria-live="off"></div>"#)
	}

	@Test func renderPlaceholder() {
		expect(div(.aria.placeholder("Search")) {}, #"<div aria-placeholder="Search"></div>"#)
	}

	@Test func renderExpanded() {
		expect(button(.aria.expanded(true)) {}, #"<button aria-expanded="true"></button>"#)
		expect(button(.aria.expanded(false)) {}, #"<button aria-expanded="false"></button>"#)
	}

	@Test func renderPressed() {
		expect(button(.aria.pressed(.true)) {}, #"<button aria-pressed="true"></button>"#)
		expect(button(.aria.pressed(.false)) {}, #"<button aria-pressed="false"></button>"#)
		expect(button(.aria.pressed(.mixed)) {}, #"<button aria-pressed="mixed"></button>"#)
		expect(button(.aria.pressed(true)) {}, #"<button aria-pressed="true"></button>"#)
		expect(button(.aria.pressed(false)) {}, #"<button aria-pressed="false"></button>"#)
	}

	@Test func renderSort() {
		expect(th(.aria.sort(.ascending)) {}, #"<th aria-sort="ascending"></th>"#)
		expect(th(.aria.sort(.descending)) {}, #"<th aria-sort="descending"></th>"#)
		expect(th(.aria.sort(.other)) {}, #"<th aria-sort="other"></th>"#)
		expect(th(.aria.sort(.none)) {}, #"<th aria-sort="none"></th>"#)
	}

	@Test func renderRoleDescription() {
		expect(div(.aria.roleDescription("slide")) {}, #"<div aria-roledescription="slide"></div>"#)
	}

	@Test func renderValueText() {
		expect(div(.aria.valueText("3 of 5")) {}, #"<div aria-valuetext="3 of 5"></div>"#)
	}

	@Test func renderRoleWithARIA() {
		expect(button(.type(.button), .role(.switch), .aria.pressed(true)) { "Dark mode" }, #"<button type="button" role="switch" aria-pressed="true">Dark mode</button>"#)
	}
}
