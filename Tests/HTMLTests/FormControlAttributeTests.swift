//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import Testing

struct FormControlAttributeTests {

	@Test func renderForm() {
		expect(button(.form("f")) {}, #"<button form="f"></button>"#)
		expect(fieldset(.form("f")) {}, #"<fieldset form="f"></fieldset>"#)
		expect(input(.form("f")), #"<input form="f">"#)
		expect(label(.form("f")) {}, #"<label form="f"></label>"#)
		expect(meter(.form("f")) {}, #"<meter form="f"></meter>"#)
		expect(object(.form("f")) {}, #"<object form="f"></object>"#)
		expect(output(.form("f")) {}, #"<output form="f"></output>"#)
		expect(select(.form("f")) {}, #"<select form="f"></select>"#)
		expect(textarea(.form("f")) {}, #"<textarea form="f"></textarea>"#)

		expect(input(.form(["a", "b"])), #"<input form="a b">"#)
		expect(input(.form("a", "b")), #"<input form="a b">"#)
	}

	@Test func renderFormAction() {
		expect(button(.formAction("/save")) {}, #"<button formaction="/save"></button>"#)
		expect(input(.formAction("/save")), #"<input formaction="/save">"#)
	}

	@Test func renderFormMethod() {
		expect(button(.formMethod(.get)) {}, #"<button formmethod="get"></button>"#)
		expect(input(.formMethod(.post)), #"<input formmethod="post">"#)
	}

	@Test func renderFormEncType() {
		expect(button(.formEncType(.multipart)) {}, #"<button formenctype="multipart/form-data"></button>"#)
		expect(input(.formEncType(.application)), #"<input formenctype="application/x-www-form-urlencoded">"#)
	}

	@Test func renderFormNoValidate() {
		expect(button(.formNoValidate) {}, "<button formnovalidate></button>")
		expect(input(.formNoValidate), "<input formnovalidate>")
	}

	@Test func renderFormTarget() {
		expect(button(.formTarget(._blank)) {}, #"<button formtarget="_blank"></button>"#)
		expect(input(.formTarget(._self)), #"<input formtarget="_self">"#)
	}

	@Test func renderSubmitButtonOverrides() {
		let draft = button(.type(.submit), .formNoValidate, .formAction("/drafts")) { "Save as draft" }
		let preview = button(.type(.submit), .formMethod(.get), .formTarget(._blank)) { "Preview" }

		expect(draft, #"<button type="submit" formnovalidate formaction="/drafts">Save as draft</button>"#)
		expect(preview, #"<button type="submit" formmethod="get" formtarget="_blank">Preview</button>"#)
	}

	@Test func renderName() {
		expect(button(.name("n")) {}, #"<button name="n"></button>"#)
		expect(details(.name("n")) {}, #"<details name="n"></details>"#)
		expect(fieldset(.name("n")) {}, #"<fieldset name="n"></fieldset>"#)
		expect(form(.name("n")) {}, #"<form name="n"></form>"#)
		expect(iframe(.name("n")) {}, #"<iframe name="n"></iframe>"#)
		expect(input(.name("n")), #"<input name="n">"#)
		expect(map(.name("n")) {}, #"<map name="n"></map>"#)
		expect(meta(.name("n")), #"<meta name="n">"#)
		expect(object(.name("n")) {}, #"<object name="n"></object>"#)
		expect(output(.name("n")) {}, #"<output name="n"></output>"#)
		expect(select(.name("n")) {}, #"<select name="n"></select>"#)
		expect(textarea(.name("n")) {}, #"<textarea name="n"></textarea>"#)
	}

	@Test func renderValue() {
		expect(button(.value("v")) {}, #"<button value="v"></button>"#)
		expect(data(.value("v")) {}, #"<data value="v"></data>"#)
		expect(input(.value("v")), #"<input value="v">"#)
		expect(li(.value("3")) {}, #"<li value="3"></li>"#)
		expect(option(.value("v")) {}, #"<option value="v"></option>"#)
		expect(meter(.value("0.5")) {}, #"<meter value="0.5"></meter>"#)
		expect(progress(.value("70")) {}, #"<progress value="70"></progress>"#)
	}

	@Test func renderOptionalValue() {
		let present: String? = "v"
		let missing: String? = nil

		expect(input(.value(present)), #"<input value="v">"#)
		expect(input(.value(missing)), "<input>")
		expect(input(.value("")), #"<input value="">"#)
		expect(input(.value(#"a "quoted" & value"#)), #"<input value="a &quot;quoted&quot; &amp; value">"#)
	}

	@Test func renderDisabled() {
		expect(button(.disabled) {}, "<button disabled></button>")
		expect(fieldset(.disabled) {}, "<fieldset disabled></fieldset>")
		expect(input(.disabled), "<input disabled>")
		expect(optgroup(.disabled) {}, "<optgroup disabled></optgroup>")
		expect(option(.disabled) {}, "<option disabled></option>")
		expect(select(.disabled) {}, "<select disabled></select>")
		expect(textarea(.disabled) {}, "<textarea disabled></textarea>")
	}

	@Test func renderReadonlyRequiredMultiple() {
		expect(input(.readonly), "<input readonly>")
		expect(textarea(.readonly) {}, "<textarea readonly></textarea>")

		expect(input(.required), "<input required>")
		expect(select(.required) {}, "<select required></select>")
		expect(textarea(.required) {}, "<textarea required></textarea>")

		expect(input(.multiple), "<input multiple>")
		expect(select(.multiple) {}, "<select multiple></select>")
	}

	@Test func renderPlaceholder() {
		expect(input(.placeholder("Name")), #"<input placeholder="Name">"#)
		expect(textarea(.placeholder("Notes")) {}, #"<textarea placeholder="Notes"></textarea>"#)
		expect(input(.placeholder(nil)), "<input>")
		expect(input(.placeholder("")), "<input>")
	}

	@Test func renderAutocomplete() {
		let present: HTML.Autocomplete? = .off
		let missing: HTML.Autocomplete? = nil

		expect(input(.autocomplete("email")), #"<input autocomplete="email">"#)
		expect(select(.autocomplete("country")) {}, #"<select autocomplete="country"></select>"#)
		expect(textarea(.autocomplete("street-address")) {}, #"<textarea autocomplete="street-address"></textarea>"#)

		expect(input(.autocomplete(present)), #"<input autocomplete="off">"#)
		expect(input(.autocomplete(missing)), "<input>")

		expect(input(.autocomplete(["shipping", "street-address"])), #"<input autocomplete="shipping street-address">"#)
		expect(input(.autocomplete("section-a", "email")), #"<input autocomplete="section-a email">"#)

		expect(input(.autocomplete(nil)), "<input>")
		expect(input(.type(.email), .autocomplete(.username, .email)), #"<input type="email" autocomplete="username email">"#)
		expect(input(.type(.text), .autocomplete("postal-code")), #"<input type="text" autocomplete="postal-code">"#)
		expect(select(.autocomplete([.organization, "work"])) {}, #"<select autocomplete="organization work"></select>"#)
		expect(textarea(.autocomplete("shipping", .name)) {}, #"<textarea autocomplete="shipping name"></textarea>"#)
	}

	@Test func renderAutocompleteTokens() {
		expect(input(.autocomplete(.on)), #"<input autocomplete="on">"#)
		expect(input(.autocomplete(.off)), #"<input autocomplete="off">"#)
		expect(input(.autocomplete(.name)), #"<input autocomplete="name">"#)
		expect(input(.autocomplete(.username)), #"<input autocomplete="username">"#)
		expect(input(.autocomplete(.email)), #"<input autocomplete="email">"#)
		expect(input(.autocomplete(.currentPassword)), #"<input autocomplete="current-password">"#)
		expect(input(.autocomplete(.newPassword)), #"<input autocomplete="new-password">"#)
		expect(input(.autocomplete(.oneTimeCode)), #"<input autocomplete="one-time-code">"#)
		expect(input(.autocomplete(.tel)), #"<input autocomplete="tel">"#)
		expect(input(.autocomplete(.organization)), #"<input autocomplete="organization">"#)
	}

	@Test func renderDirName() {
		expect(input(.dirName("comment.dir")), #"<input dirname="comment.dir">"#)
		expect(textarea(.dirName("comment.dir")) {}, #"<textarea dirname="comment.dir"></textarea>"#)
	}

	@Test func renderLabel() {
		expect(option(.label("A")) {}, #"<option label="A"></option>"#)
		expect(optgroup(.label("Group")) {}, #"<optgroup label="Group"></optgroup>"#)
		expect(track(.label("English")), #"<track label="English">"#)
	}

	@Test func renderLimits() {
		expect(input(.min(1), .max(10)), #"<input min="1" max="10">"#)
		expect(meter(.min(0), .max(100)) {}, #"<meter min="0" max="100"></meter>"#)
		expect(progress(.max(100)) {}, #"<progress max="100"></progress>"#)

		expect(input(.maxLength(64)), #"<input maxlength="64">"#)
		expect(textarea(.maxLength(500)) {}, #"<textarea maxlength="500"></textarea>"#)

		expect(input(.minLength(8)), #"<input minlength="8">"#)
		expect(textarea(.minLength(20)) {}, #"<textarea minlength="20"></textarea>"#)
		expect(input(.type(.password), .minLength(8), .maxLength(64)), #"<input type="password" minlength="8" maxlength="64">"#)

		expect(input(.size(20)), #"<input size="20">"#)
		expect(select(.size(3)) {}, #"<select size="3"></select>"#)
	}

	@Test func renderDecimalLimits() {
		expect(input(.type(.number), .min(0), .max(1.5), .step(0.5)), #"<input type="number" min="0" max="1.5" step="0.5">"#)
		expect(input(.min(-0.5)), #"<input min="-0.5">"#)
		expect(meter(.min(0), .max(1), .low(0.25), .high(0.75), .value("0.5")) {}, #"<meter min="0" max="1" low="0.25" high="0.75" value="0.5"></meter>"#)
		expect(meter(.min(0.5), .max(2.5), .optimum(1.5)) {}, #"<meter min="0.5" max="2.5" optimum="1.5"></meter>"#)
		expect(progress(.max(1.5)) {}, #"<progress max="1.5"></progress>"#)
	}

	@Test func renderDateAndTimeLimits() {
		expect(input(.type(.date), .min("2027-01-01"), .max("2027-12-31")), #"<input type="date" min="2027-01-01" max="2027-12-31">"#)
		expect(input(.type(.time), .max("18:00"), .step(.any)), #"<input type="time" max="18:00" step="any">"#)
	}

	@Test func renderLimitsFromVariables() {
		let integer = 2
		let decimal = 2.5
		let date = "2027-01-01"

		expect(input(.min(integer), .max(integer), .step(integer)), #"<input min="2" max="2" step="2">"#)
		expect(input(.min(decimal), .max(decimal), .step(decimal)), #"<input min="2.5" max="2.5" step="2.5">"#)
		expect(input(.min(date), .max(date)), #"<input min="2027-01-01" max="2027-01-01">"#)
	}

	@Test func renderFor() {
		expect(label(.for("email")) {}, #"<label for="email"></label>"#)
		expect(output(.for("a")) {}, #"<output for="a"></output>"#)
		expect(output(.for(["a", "b"])) {}, #"<output for="a b"></output>"#)
		expect(output(.for("a", "b")) {}, #"<output for="a b"></output>"#)
	}

	// MARK: - Input

	@Test func renderInputAttributes() {
		expect(input(.accept("image/*")), #"<input accept="image/*">"#)
		expect(input(.checked), "<input checked>")
		expect(input(.list("suggestions")), #"<input list="suggestions">"#)
		expect(input(.pattern("[0-9]{4}")), #"<input pattern="[0-9]{4}">"#)
		expect(input(.step(5)), #"<input step="5">"#)
	}

	@Test func renderInputType() {
		expect(input(.type(.button)), #"<input type="button">"#)
		expect(input(.type(.checkbox)), #"<input type="checkbox">"#)
		expect(input(.type(.color)), #"<input type="color">"#)
		expect(input(.type(.date)), #"<input type="date">"#)
		expect(input(.type(.datetimeLocal)), #"<input type="datetime-local">"#)
		expect(input(.type(.email)), #"<input type="email">"#)
		expect(input(.type(.file)), #"<input type="file">"#)
		expect(input(.type(.hidden)), #"<input type="hidden">"#)
		expect(input(.type(.image)), #"<input type="image">"#)
		expect(input(.type(.month)), #"<input type="month">"#)
		expect(input(.type(.number)), #"<input type="number">"#)
		expect(input(.type(.password)), #"<input type="password">"#)
		expect(input(.type(.radio)), #"<input type="radio">"#)
		expect(input(.type(.range)), #"<input type="range">"#)
		expect(input(.type(.reset)), #"<input type="reset">"#)
		expect(input(.type(.search)), #"<input type="search">"#)
		expect(input(.type(.submit)), #"<input type="submit">"#)
		expect(input(.type(.tel)), #"<input type="tel">"#)
		expect(input(.type(.text)), #"<input type="text">"#)
		expect(input(.type(.time)), #"<input type="time">"#)
		expect(input(.type(.url)), #"<input type="url">"#)
		expect(input(.type(.week)), #"<input type="week">"#)
	}

	// MARK: - Other Controls

	@Test func renderTextareaAttributes() {
		expect(textarea(.cols(40), .rows(5), .wrap(.hard)) {}, #"<textarea cols="40" rows="5" wrap="hard"></textarea>"#)
		expect(textarea(.wrap(.soft)) {}, #"<textarea wrap="soft"></textarea>"#)
	}

	@Test func renderOptionSelected() {
		expect(option(.value("de"), .selected) { "German" }, #"<option value="de" selected>German</option>"#)
	}

	@Test func renderMeterAttributes() {
		expect(meter(.low(25), .high(75), .optimum(50)) {}, #"<meter low="25" high="75" optimum="50"></meter>"#)
	}

	@Test func renderLabelledField() {
		let test = div(.class("field")) {
			label(.for("email")) { "Email" }
			input(.id("email"), .name("email"), .type(.email), .placeholder("you@example.com"), .autocomplete("email"), .required)
		}

		expect(test, #"<div class="field"><label for="email">Email</label><input id="email" name="email" type="email" placeholder="you@example.com" autocomplete="email" required></div>"#)
	}
}
