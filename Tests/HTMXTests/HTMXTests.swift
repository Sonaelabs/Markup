//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import HTML
import HTMX
import Testing

struct HTMXTests {

	@Test func `hx-get`() {
		expect(.hx.get("/"),     "hx-get", "/")
		expect(.hx.get("/test"), "hx-get", "/test")
	}

	@Test func `hx-post`() {
		expect(.hx.post("/"),     "hx-post", "/")
		expect(.hx.post("/test"), "hx-post", "/test")
	}

	@Test func `hx-put`() {
		expect(.hx.put("/"),     "hx-put", "/")
		expect(.hx.put("/test"), "hx-put", "/test")
	}

	@Test func `hx-patch`() {
		expect(.hx.patch("/"),     "hx-patch", "/")
		expect(.hx.patch("/test"), "hx-patch", "/test")
	}

	@Test func `hx-delete`() {
		expect(.hx.delete("/"),     "hx-delete", "/")
		expect(.hx.delete("/test"), "hx-delete", "/test")
	}

	@Test func `hx-query`() {
		expect(.hx.query("/"),     "hx-query", "/")
		expect(.hx.query("/test"), "hx-query", "/test")
	}

	@Test func `hx-trigger`() {
		expect(.hx.trigger(.load),                            "hx-trigger", "load")
		expect(.hx.trigger(.load, .click.delay(.seconds(1))), "hx-trigger", "load, click delay:1s")

		expect(.hx.trigger(.revealed), "hx-trigger", "revealed")

		expect(.hx.trigger(.intersect),                            "hx-trigger", "intersect")
		expect(.hx.trigger(.intersect.once()),                     "hx-trigger", "intersect once")
		expect(.hx.trigger(.intersect(root: "#scroll-container")), "hx-trigger", "intersect root:#scroll-container")
		expect(.hx.trigger(.intersect(threshold: 0.5)),            "hx-trigger", "intersect threshold:0.5")

		expect(.hx.trigger(.intersect(root: "#list", threshold: 0.5)),                     "hx-trigger", "intersect root:#list threshold:0.5")
		expect(.hx.trigger(.intersect(root: "#list", rootMargin: "10px", threshold: 0.5)), "hx-trigger", "intersect root:#list rootMargin:10px threshold:0.5")
		expect(.hx.trigger(.intersect(root: "#list", threshold: 0.5).once()),              "hx-trigger", "intersect root:#list threshold:0.5 once")

		expect(.hx.trigger(.every(.seconds(1))),        "hx-trigger", "every 1s")
		expect(.hx.trigger(.every(.milliseconds(200))), "hx-trigger", "every 200ms")

		expect(.hx.trigger(.click),      "hx-trigger", "click")
		expect(.hx.trigger(.keyUp),      "hx-trigger", "keyup")
		expect(.hx.trigger(.submit),     "hx-trigger", "submit")
		expect(.hx.trigger(.change),     "hx-trigger", "change")
		expect(.hx.trigger(.mouseEnter), "hx-trigger", "mouseenter")

		expect(.hx.trigger(.click.once()),                       "hx-trigger", "click once")
		expect(.hx.trigger(.click.changed()),                    "hx-trigger", "click changed")
		expect(.hx.trigger(.click.delay(.seconds(2))),           "hx-trigger", "click delay:2s")
		expect(.hx.trigger(.click.throttle(.milliseconds(300))), "hx-trigger", "click throttle:300ms")
		expect(.hx.trigger(.click.halt()),                       "hx-trigger", "click halt")

		expect(.hx.trigger(.click.from("body")),             "hx-trigger", "click from:body")
		expect(.hx.trigger(.click.from(.document)),          "hx-trigger", "click from:document")
		expect(.hx.trigger(.click.from(.window)),            "hx-trigger", "click from:window")
		expect(.hx.trigger(.click.from(.itself)),            "hx-trigger", "click from:self")
		expect(.hx.trigger(.click.from(.outside)),           "hx-trigger", "click from:outside")
		expect(.hx.trigger(.click.from("#foo")),             "hx-trigger", "click from:#foo")
		expect(.hx.trigger(.click.from(.closest(".foo"))),   "hx-trigger", "click from:'closest .foo'")
		expect(.hx.trigger(.click.from(.find(".child"))),    "hx-trigger", "click from:'find .child'")
		expect(.hx.trigger(.click.from(.next("input"))),     "hx-trigger", "click from:'next input'")
		expect(.hx.trigger(.click.from(.previous("input"))), "hx-trigger", "click from:'previous input'")
		expect(.hx.trigger(.click.from(.next)),              "hx-trigger", "click from:next")
		expect(.hx.trigger(.click.from(.previous)),          "hx-trigger", "click from:previous")
		expect(.hx.trigger(.click.from(.outside).halt()),    "hx-trigger", "click from:outside halt")

		expect(.hx.trigger(.click.target("#foo")), "hx-trigger", "click target:#foo")
		expect(.hx.trigger(.click.target("#foo")), "hx-trigger", "click target:#foo")

		expect(.hx.trigger(.click.target(".foo, .bar")),             "hx-trigger", "click target:'.foo, .bar'")
		expect(.hx.trigger(.intersect(root: "closest .list")),       "hx-trigger", "intersect root:'closest .list'")
		expect(.hx.trigger(.intersect(rootMargin: "10px")),          "hx-trigger", "intersect rootMargin:10px")
		expect(.hx.trigger(.intersect(rootMargin: "0px 0px -10px")), "hx-trigger", "intersect rootMargin:'0px 0px -10px'")

		expect(.hx.trigger(.intersect(root: "closest .list", rootMargin: "0px 10px", threshold: 0.5)), "hx-trigger", "intersect root:'closest .list' rootMargin:'0px 10px' threshold:0.5")

		expect(.hx.trigger(.load, .click.from(".foo, .bar").once(), .keyUp), "hx-trigger", "load, click from:'.foo, .bar' once, keyup")

		expect(.hx.trigger("my-custom-event"), "hx-trigger", "my-custom-event")

		expect(.hx.trigger(.event("foo")),               "hx-trigger", "foo")
		expect(.hx.trigger(.event("foo").from("body")),  "hx-trigger", "foo from:body")
		expect(.hx.trigger(.load, .event("foo").once()), "hx-trigger", "load, foo once")
	}

	@Test func `hx-swap`() {
		expect(.hx.swap(.innerHTML),   "hx-swap", "innerHTML")
		expect(.hx.swap(.outerHTML),   "hx-swap", "outerHTML")
		expect(.hx.swap(.textContent), "hx-swap", "textContent")
		expect(.hx.swap(.beforeBegin), "hx-swap", "beforebegin")
		expect(.hx.swap(.afterBegin),  "hx-swap", "afterbegin")
		expect(.hx.swap(.beforeEnd),   "hx-swap", "beforeend")
		expect(.hx.swap(.afterEnd),    "hx-swap", "afterend")
		expect(.hx.swap(.innerMorph),  "hx-swap", "innerMorph")
		expect(.hx.swap(.outerMorph),  "hx-swap", "outerMorph")
		expect(.hx.swap(.outerSync),   "hx-swap", "outerSync")
		expect(.hx.swap(.delete),      "hx-swap", "delete")
		expect(.hx.swap(.none),        "hx-swap", "none")

		expect(.hx.swap(.innerHTML.swap(.seconds(1))),          "hx-swap", "innerHTML swap:1s")
		expect(.hx.swap(.innerHTML.swap(.milliseconds(200))),   "hx-swap", "innerHTML swap:200ms")
		expect(.hx.swap(.outerHTML.settle(.milliseconds(300))), "hx-swap", "outerHTML settle:300ms")

		expect(.hx.swap(.beforeEnd.scroll(.top)),                    "hx-swap", "beforeend scroll:top")
		expect(.hx.swap(.beforeEnd.scroll(.bottom)),                 "hx-swap", "beforeend scroll:bottom")
		expect(.hx.swap(.innerHTML.scroll(.top, "window")),          "hx-swap", "innerHTML scroll:top scrollTarget:window")
		expect(.hx.swap(.innerHTML.scroll(.bottom, "#container")),   "hx-swap", "innerHTML scroll:bottom scrollTarget:#container")
		expect(.hx.swap(.innerHTML.scroll(.top, .closest(".list"))), "hx-swap", "innerHTML scroll:top scrollTarget:'closest .list'")

		expect(.hx.swap(.innerHTML.show(.top)),               "hx-swap", "innerHTML show:top")
		expect(.hx.swap(.innerHTML.show(.bottom)),            "hx-swap", "innerHTML show:bottom")
		expect(.hx.swap(.innerHTML.show(.top, "window")),     "hx-swap", "innerHTML show:top showTarget:window")
		expect(.hx.swap(.innerHTML.show(.bottom, "#result")), "hx-swap", "innerHTML show:bottom showTarget:#result")
		expect(.hx.swap(.innerHTML.show(.top, .closest(".list"))), "hx-swap", "innerHTML show:top showTarget:'closest .list'")
		expect(.hx.swap(.outerHTML.showNone()),               "hx-swap", "outerHTML show:none")

		expect(.hx.swap(.outerHTML.focusScroll(true)),  "hx-swap", "outerHTML focusScroll:true")
		expect(.hx.swap(.outerHTML.focusScroll(false)), "hx-swap", "outerHTML focusScroll:false")

		expect(.hx.swap(.outerHTML.ignoreTitle()),      "hx-swap", "outerHTML ignoreTitle:true")
		expect(.hx.swap(.outerHTML.ignoreTitle(true)),  "hx-swap", "outerHTML ignoreTitle:true")
		expect(.hx.swap(.outerHTML.ignoreTitle(false)), "hx-swap", "outerHTML ignoreTitle:false")

		expect(.hx.swap(.outerHTML.transition()),      "hx-swap", "outerHTML transition:true")
		expect(.hx.swap(.outerHTML.transition(true)),  "hx-swap", "outerHTML transition:true")
		expect(.hx.swap(.outerHTML.transition(false)), "hx-swap", "outerHTML transition:false")

		expect(.hx.swap(.innerHTML.target("#list")),                "hx-swap", "innerHTML target:#list")
		expect(.hx.swap(.innerHTML.target("li:first-child")),       "hx-swap", "innerHTML target:li:first-child")
		expect(.hx.swap(.innerHTML.target("#list li:first-child")), "hx-swap", "innerHTML target:'#list li:first-child'")
		expect(.hx.swap(.innerHTML.target(.closest(".list"))),      "hx-swap", "innerHTML target:'closest .list'")
		expect(.hx.swap(.innerHTML.target(.global(.next(".list")))), "hx-swap", "innerHTML target:'global next .list'")
		expect(.hx.swap(.default.target("#list")),                  "hx-swap", "target:#list")

		expect(.hx.swap(.innerHTML.strip()),      "hx-swap", "innerHTML strip:true")
		expect(.hx.swap(.innerHTML.strip(true)),  "hx-swap", "innerHTML strip:true")
		expect(.hx.swap(.innerHTML.strip(false)), "hx-swap", "innerHTML strip:false")

		expect(.hx.swap(.innerHTML.swapEmpty()),      "hx-swap", "innerHTML swapEmpty:true")
		expect(.hx.swap(.innerHTML.swapEmpty(true)),  "hx-swap", "innerHTML swapEmpty:true")
		expect(.hx.swap(.innerHTML.swapEmpty(false)), "hx-swap", "innerHTML swapEmpty:false")

		expect(.hx.swap(.innerHTML.target("#list").strip()), "hx-swap", "innerHTML target:#list strip:true")

		expect(.hx.swap(.innerHTML.transition(true).swap(.milliseconds(200))),                        "hx-swap", "innerHTML transition:true swap:200ms")
		expect(.hx.swap(.innerHTML.swap(.milliseconds(200)).settle(.milliseconds(100)).scroll(.top)), "hx-swap", "innerHTML swap:200ms settle:100ms scroll:top")
		expect(.hx.swap(.innerHTML.scroll(.top).settle(.milliseconds(100)).swap(.milliseconds(200))), "hx-swap", "innerHTML scroll:top settle:100ms swap:200ms")
		expect(.hx.swap(.outerHTML.transition(true).ignoreTitle().focusScroll(true)),                 "hx-swap", "outerHTML transition:true ignoreTitle:true focusScroll:true")
	}

	@Test func `hx-target`() {
		expect(.hx.target(.this), "hx-target", "this")

		expect(.hx.target("#result"),              "hx-target", "#result")
		expect(.hx.target(".result"),              "hx-target", ".result")
		expect(.hx.target(".result.active"),       "hx-target", ".result.active")
		expect(.hx.target("[data-target='true']"), "hx-target", "[data-target='true']")
		expect(.hx.target("div.result"),           "hx-target", "div.result")
		expect(.hx.target("#result > .inner"),     "hx-target", "#result > .inner")
		expect(.hx.target("ul li:first-child"),    "hx-target", "ul li:first-child")

		expect(.hx.target(.closest("tr")),         "hx-target", "closest tr")
		expect(.hx.target(.closest(".row")),       "hx-target", "closest .row")
		expect(.hx.target(.closest("#container")), "hx-target", "closest #container")
		expect(.hx.target(.closest("[data-row]")), "hx-target", "closest [data-row]")
		expect(.hx.target(.closest("form")),       "hx-target", "closest form")

		expect(.hx.target(.find(".inner")),             "hx-target", "find .inner")
		expect(.hx.target(.find("span")),               "hx-target", "find span")
		expect(.hx.target(.find("[data-value]")),       "hx-target", "find [data-value]")
		expect(.hx.target(.find("input[type='text']")), "hx-target", "find input[type='text']")

		expect(.hx.target(.next),                        "hx-target", "next")
		expect(.hx.target(.next(#".item"#)),             "hx-target", "next .item")
		expect(.hx.target(.next(#"tr"#)),                "hx-target", "next tr")
		expect(.hx.target(.next(#"[data-active]"#)),     "hx-target", "next [data-active]")

		expect(.hx.target(.previous),                    "hx-target", "previous")
		expect(.hx.target(.previous(#".item"#)),         "hx-target", "previous .item")
		expect(.hx.target(.previous(#"tr"#)),            "hx-target", "previous tr")
		expect(.hx.target(.previous(#"[data-active]"#)), "hx-target", "previous [data-active]")

		expect(.hx.target(.findAll(".item")), "hx-target", "findAll .item")
		expect(.hx.target(.host),             "hx-target", "host")

		expect(.hx.target(.global("#result")),         "hx-target", "global #result")
		expect(.hx.target(.global(.next(".panel"))),   "hx-target", "global next .panel")
		expect(.hx.target(.global(.closest(".card"))), "hx-target", "global closest .card")
	}

	@Test func `hx-select`() {
		expect(.hx.select("#info-details"),        "hx-select", "#info-details")
		expect(.hx.select(".content"),             "hx-select", ".content")
		expect(.hx.select("[data-role='detail']"), "hx-select", "[data-role='detail']")
		expect(.hx.select("form input"),           "hx-select", "form input")
		expect(.hx.select("div.item"),             "hx-select", "div.item")
		expect(.hx.select("tr:nth-child(2)"),      "hx-select", "tr:nth-child(2)")
	}

	@Test func `hx-selectOOB`() {
		expect(.hx.selectOOB("foo"), "hx-select-oob", "foo")

		expect(.hx.selectOOB("#alert"),                       "hx-select-oob", "#alert")
		expect(.hx.selectOOB(.element("#count", .innerHTML)), "hx-select-oob", "#count:innerHTML")

		expect(.hx.selectOOB("#alert", "#count"),                                                 "hx-select-oob", "#alert,#count")
		expect(.hx.selectOOB(.element("#alert", .outerMorph), .element("#messages", .beforeEnd)), "hx-select-oob", "#alert:outerMorph,#messages:beforeend")

		expect(.hx.selectOOB("#alert", .element("#count", .innerHTML)), "hx-select-oob", "#alert,#count:innerHTML")
		expect(.hx.selectOOB(.element("#count", .innerHTML), "#alert"), "hx-select-oob", "#count:innerHTML,#alert")
	}

	@Test func `hx-swapOOB`() {
		expect(.hx.swapOOB("foo"), "hx-swap-oob", "foo")

		expect(.hx.swapOOB(.true),        "hx-swap-oob", "true")
		expect(.hx.swapOOB(.innerHTML),   "hx-swap-oob", "innerHTML")
		expect(.hx.swapOOB(.outerHTML),   "hx-swap-oob", "outerHTML")
		expect(.hx.swapOOB(.textContent), "hx-swap-oob", "textContent")
		expect(.hx.swapOOB(.beforeBegin), "hx-swap-oob", "beforebegin")
		expect(.hx.swapOOB(.afterBegin),  "hx-swap-oob", "afterbegin")
		expect(.hx.swapOOB(.beforeEnd),   "hx-swap-oob", "beforeend")
		expect(.hx.swapOOB(.afterEnd),    "hx-swap-oob", "afterend")
		expect(.hx.swapOOB(.innerMorph),  "hx-swap-oob", "innerMorph")
		expect(.hx.swapOOB(.outerMorph),  "hx-swap-oob", "outerMorph")
		expect(.hx.swapOOB(.outerSync),   "hx-swap-oob", "outerSync")
		expect(.hx.swapOOB(.delete),      "hx-swap-oob", "delete")
		expect(.hx.swapOOB(.none),        "hx-swap-oob", "none")

		expect(.hx.swapOOB(.innerHTML("#list")),   "hx-swap-oob", "innerHTML target:#list")
		expect(.hx.swapOOB(.outerHTML("#list")),   "hx-swap-oob", "outerHTML target:#list")
		expect(.hx.swapOOB(.textContent("#list")), "hx-swap-oob", "textContent target:#list")
		expect(.hx.swapOOB(.beforeBegin("#list")), "hx-swap-oob", "beforebegin target:#list")
		expect(.hx.swapOOB(.afterBegin("#list")),  "hx-swap-oob", "afterbegin target:#list")
		expect(.hx.swapOOB(.beforeEnd("#list")),   "hx-swap-oob", "beforeend target:#list")
		expect(.hx.swapOOB(.afterEnd("#list")),    "hx-swap-oob", "afterend target:#list")
		expect(.hx.swapOOB(.innerMorph("#list")),  "hx-swap-oob", "innerMorph target:#list")
		expect(.hx.swapOOB(.outerMorph("#list")),  "hx-swap-oob", "outerMorph target:#list")
		expect(.hx.swapOOB(.outerSync("#list")),   "hx-swap-oob", "outerSync target:#list")
		expect(.hx.swapOOB(.delete("#list")),      "hx-swap-oob", "delete target:#list")

		expect(.hx.swapOOB(.innerHTML("li:first-child")),        "hx-swap-oob", "innerHTML target:li:first-child")
		expect(.hx.swapOOB(.innerMorph("#list li:first-child")), "hx-swap-oob", "innerMorph target:'#list li:first-child'")
	}

	@Test func `hx-confirm`() {
		expect(.hx.confirm("Hello World"), "hx-confirm", "Hello World")
	}

	@Test func `hx-vals`() {
		expect(.hx.vals(["foo": "bar"]),              "hx-vals", #"{"foo": "bar"}"#)
		expect(.hx.vals(["foo": "bar", "baz": "13"]), "hx-vals", #"{"foo": "bar", "baz": "13"}"#)

		expect(.hx.vals([#"a"b"#: "foo"]), "hx-vals", #"{"a\"b": "foo"}"#)
		expect(.hx.vals(["foo": #"a"b"#]), "hx-vals", #"{"foo": "a\"b"}"#)
		expect(.hx.vals([#"a\b"#: "foo"]), "hx-vals", #"{"a\\b": "foo"}"#)
		expect(.hx.vals(["foo": #"a\b"#]), "hx-vals", #"{"foo": "a\\b"}"#)
		expect(.hx.vals(["a\nb": "foo"]),  "hx-vals", #"{"a\nb": "foo"}"#)
		expect(.hx.vals(["foo": "a\nb"]),  "hx-vals", #"{"foo": "a\nb"}"#)
	}

	@Test func `hx-vals with typed values`() {
		let name = "Anna"

		expect(.hx.vals(["foo": .string(name)]),    "hx-vals", #"{"foo": "Anna"}"#)
		expect(.hx.vals(["foo": "Hello \(name)"]),  "hx-vals", #"{"foo": "Hello Anna"}"#)
		expect(.hx.vals(["foo": 2]),                "hx-vals", #"{"foo": 2}"#)
		expect(.hx.vals(["foo": -2]),               "hx-vals", #"{"foo": -2}"#)
		expect(.hx.vals(["foo": .integer(.max)]),   "hx-vals", #"{"foo": 9223372036854775807}"#)
		expect(.hx.vals(["foo": 0.5]),              "hx-vals", #"{"foo": 0.5}"#)
		expect(.hx.vals(["foo": -0.5]),             "hx-vals", #"{"foo": -0.5}"#)
		expect(.hx.vals(["foo": .number(2)]),       "hx-vals", #"{"foo": 2.0}"#)
		expect(.hx.vals(["foo": 1e20]),             "hx-vals", #"{"foo": 1e+20}"#)
		expect(.hx.vals(["foo": 1e-7]),             "hx-vals", #"{"foo": 1e-07}"#)
		expect(.hx.vals(["foo": true]),             "hx-vals", #"{"foo": true}"#)
		expect(.hx.vals(["foo": false]),            "hx-vals", #"{"foo": false}"#)
	}

	@Test func `hx-vals with arrays and objects`() {
		expect(.hx.vals([:]),          "hx-vals", "{}")
		expect(.hx.vals(["foo": [:]]), "hx-vals", #"{"foo": {}}"#)
		expect(.hx.vals(["foo": []]),  "hx-vals", #"{"foo": []}"#)

		expect(.hx.vals(["foo": ["a", 1, 0.5, true]]),            "hx-vals", #"{"foo": ["a", 1, 0.5, true]}"#)
		expect(.hx.vals(["foo": [["a"], ["b": "c"]]]),            "hx-vals", #"{"foo": [["a"], {"b": "c"}]}"#)
		expect(.hx.vals(["foo": ["bar": ["baz": [1, 2]]]]),       "hx-vals", #"{"foo": {"bar": {"baz": [1, 2]}}}"#)
		expect(.hx.vals(["foo": [#"a"b"#: [#"c\d"#, "e\nf"]]]),   "hx-vals", #"{"foo": {"a\"b": ["c\\d", "e\nf"]}}"#)

		expect(
			.hx.vals(["page": 2, "archived": false, "filter": ["name": "Anna"], "tags": ["a", "b"]]),
			"hx-vals",
			#"{"page": 2, "archived": false, "filter": {"name": "Anna"}, "tags": ["a", "b"]}"#
		)
	}

	@Test func `hx-vals keeps the order of keys`() {
		expect(.hx.vals(["e": 1, "b": 2, "d": 3, "a": 4, "c": 5]),          "hx-vals", #"{"e": 1, "b": 2, "d": 3, "a": 4, "c": 5}"#)
		expect(.hx.vals(["foo": ["e": 1, "b": 2, "d": 3, "a": 4, "c": 5]]), "hx-vals", #"{"foo": {"e": 1, "b": 2, "d": 3, "a": 4, "c": 5}}"#)
	}

	@Test func `hx-vals escapes for JSON and HTML`() {
		let html = div(.hx.vals(["name": #"a "b""#])) {}
		#expect(html.write() == #"<div hx-vals="{&quot;name&quot;: &quot;a \&quot;b\&quot;&quot;}"></div>"#)
	}

	@Test func `hx-include`() {
		expect(.hx.include(.this),             "hx-include", "this")
		expect(.hx.include(.closest("#foo")),  "hx-include", "closest #foo")
		expect(.hx.include(.find("#foo")),     "hx-include", "find #foo")
		expect(.hx.include(.next("#foo")),     "hx-include", "next #foo")
		expect(.hx.include(.previous("#foo")), "hx-include", "previous #foo")
		expect(.hx.include(.name("foo")),      "hx-include", "[name='foo']")
		expect(.hx.include(.findAll("input")), "hx-include", "findAll input")
		expect(.hx.include(.host),             "hx-include", "host")
		expect(.hx.include(.global("#foo")),   "hx-include", "global #foo")

		expect(.hx.include(.this, .name("foo")), "hx-include", "this, [name='foo']")
		expect(.hx.include(.findAll("input"), "#foo"), "hx-include", "findAll input, #foo")
	}

	@Test func `hx-headers`() {
		let token = "foo"

		expect(.hx.headers([:]),                          "hx-headers", "{}")
		expect(.hx.headers(["X-Request-Source": "list"]), "hx-headers", #"{"X-Request-Source": "list"}"#)
		expect(.hx.headers(["X-CSRF-TOKEN": token]),      "hx-headers", #"{"X-CSRF-TOKEN": "foo"}"#)
		expect(.hx.headers(["X-Foo": #"a"b\c"#]),         "hx-headers", #"{"X-Foo": "a\"b\\c"}"#)

		expect(.hx.headers(["X-D": "1", "X-B": "2", "X-C": "3", "X-A": "4"]), "hx-headers", #"{"X-D": "1", "X-B": "2", "X-C": "3", "X-A": "4"}"#)
	}

	@Test func `hx-headers escapes for JSON and HTML`() {
		let html = div(.hx.headers(["X-Foo": #"a "b""#])) {}
		#expect(html.write() == #"<div hx-headers="{&quot;X-Foo&quot;: &quot;a \&quot;b\&quot;&quot;}"></div>"#)
	}

	@Test func `hx-encoding`() {
		expect(.hx.encoding(.application), "hx-encoding", "application/x-www-form-urlencoded")
		expect(.hx.encoding(.multipart),   "hx-encoding", "multipart/form-data")
	}

	@Test func `hx-push-url`() {
		expect(.hx.pushURL(true),    "hx-push-url", "true")
		expect(.hx.pushURL("/"),     "hx-push-url", "/")
		expect(.hx.pushURL("/test"), "hx-push-url", "/test")
	}

	@Test func `hx-replace-url`() {
		expect(.hx.replaceURL(true),    "hx-replace-url", "true")
		expect(.hx.replaceURL("/"),     "hx-replace-url", "/")
		expect(.hx.replaceURL("/test"), "hx-replace-url", "/test")
	}

	@Test func `hx-history-elt`() {
		expect(.hx.historyElt, "hx-history-elt", .empty)
	}

	@Test func `hx-ignore`() {
		expect(.hx.ignore, "hx-ignore", .empty)
	}

	@Test func `hx-boost`() {
		expect(.hx.boost(true),  "hx-boost", "true")
		expect(.hx.boost(false), "hx-boost", "false")
	}

	@Test func `hx-boost options`() {
		expect(.hx.boost(), "hx-boost", "true")

		expect(.hx.boost(swap: .outerSync), "hx-boost", "swap:outerSync")
		expect(.hx.boost(target: "#main"),  "hx-boost", "target:#main")
		expect(.hx.boost(select: "#main"),  "hx-boost", "select:#main")

		expect(.hx.boost(swap: .outerSync, target: "#main", select: "#main"), "hx-boost", "swap:outerSync target:#main select:#main")

		expect(.hx.boost(swap: .innerHTML.swap(.seconds(1))),        "hx-boost", "swap:'innerHTML swap:1s'")
		expect(.hx.boost(swap: .innerHTML.target(.closest(".foo"))), "hx-boost", #"swap:"innerHTML target:'closest .foo'""#)
		expect(.hx.boost(target: .closest("main")),                  "hx-boost", "target:'closest main'")
		expect(.hx.boost(select: ".foo, .bar"),                      "hx-boost", "select:'.foo, .bar'")
		expect(.hx.boost(swap: .default, target: "#main"),           "hx-boost", "swap:'' target:#main")

		let html = a(.href("/rooms"), .hx.boost(swap: .outerSync, target: "#main", select: "#main")) { "Rooms" }
		#expect(html.write() == ##"<a href="/rooms" hx-boost="swap:outerSync target:#main select:#main">Rooms</a>"##)
	}

	@Test func `hx-preload`() {
		expect(.hx.preload, "hx-preload", .empty)

		expect(.hx.preload(.mouseOver),              "hx-preload", "mouseover")
		expect(.hx.preload(.mouseOver, .touchStart), "hx-preload", "mouseover, touchstart")

		expect(.hx.preload(.mouseOver.timeout(.seconds(10))),              "hx-preload", "mouseover timeout:10s")
		expect(.hx.preload(.mouseOver.timeout(.milliseconds(1500))),       "hx-preload", "mouseover timeout:1500ms")
		expect(.hx.preload(.mouseOver, .touchStart.timeout(.seconds(10))), "hx-preload", "mouseover, touchstart timeout:10s")

		let bookings = a(.hx.get("/bookings"), .hx.preload) { "Bookings" }
		#expect(bookings.write() == #"<a hx-get="/bookings" hx-preload>Bookings</a>"#)

		let reports = a(.hx.get("/reports"), .hx.preload(.mouseOver.timeout(.seconds(10)))) { "Reports" }
		#expect(reports.write() == #"<a hx-get="/reports" hx-preload="mouseover timeout:10s">Reports</a>"#)
	}

	@Test func `hx-pending`() {
		expect(.hx.pending("#skeleton"), "hx-pending", "#skeleton")

		let html = button(.hx.get("/list"), .hx.pending("#skeleton")) { "Load" }
		#expect(html.write() == ##"<button hx-get="/list" hx-pending="#skeleton">Load</button>"##)
	}

	@Test func `hx-indicator`() {
		expect(.hx.indicator(.closest(".foo")),         "hx-indicator", "closest .foo")
		expect(.hx.indicator(.closest(".foo"), "#ind"), "hx-indicator", "closest .foo, #ind")

		expect(.hx.indicator(.find(".foo")),     "hx-indicator", "find .foo")
		expect(.hx.indicator(.next),             "hx-indicator", "next")
		expect(.hx.indicator(.next(".foo")),     "hx-indicator", "next .foo")
		expect(.hx.indicator(.previous),         "hx-indicator", "previous")
		expect(.hx.indicator(.previous(".foo")), "hx-indicator", "previous .foo")
		expect(.hx.indicator(.findAll(".foo")),  "hx-indicator", "findAll .foo")
	}

	@Test func `hx-sync`() {
		expect(.hx.sync(.this), 		           "hx-sync", "this")
		expect(.hx.sync(.this, .replace),          "hx-sync", "this:replace")
		expect(.hx.sync(.closest("form")),         "hx-sync", "closest form")
		expect(.hx.sync(.closest("form"), .abort), "hx-sync", "closest form:abort")
	}

	@Test func `hx-sync without a selector`() {
		expect(.hx.sync(.drop),       "hx-sync", "drop")
		expect(.hx.sync(.abort),      "hx-sync", "abort")
		expect(.hx.sync(.replace),    "hx-sync", "replace")
		expect(.hx.sync(.queueFirst), "hx-sync", "queue first")
		expect(.hx.sync(.queueLast),  "hx-sync", "queue last")
		expect(.hx.sync(.queueAll),   "hx-sync", "queue all")

		let html = button(.hx.post("/save"), .hx.sync(.replace)) { "Save" }
		#expect(html.write() == #"<button hx-post="/save" hx-sync="replace">Save</button>"#)
	}

	@Test func `hx-status`() {
		expect(.hx.status(422, .swap(.none)),          "hx-status:422", "swap:none")
		expect(.hx.status(.clientError, .swap(.none)), "hx-status:4xx", "swap:none")
		expect(.hx.status(.serverError, .swap(.none)), "hx-status:5xx", "swap:none")
		expect(.hx.status(.prefix(5), .swap(.none)),   "hx-status:5xx", "swap:none")
		expect(.hx.status(.prefix(50), .swap(.none)),  "hx-status:50x", "swap:none")
	}

	@Test func `hx-status options`() {
		expect(.hx.status(422, .swap(.innerHTML)),                          "hx-status:422", "swap:innerHTML")
		expect(.hx.status(422, .swap(.innerHTML.swap(.seconds(1)))),        "hx-status:422", "swap:'innerHTML swap:1s'")
		expect(.hx.status(422, .swap(.innerHTML.target(.closest(".foo")))), "hx-status:422", #"swap:"innerHTML target:'closest .foo'""#)
		expect(.hx.status(422, .swap(.default), .target("#errors")),        "hx-status:422", "swap:'' target:#errors")

		expect(.hx.status(422, .target("#errors")),      "hx-status:422", "target:#errors")
		expect(.hx.status(422, .target(.closest("tr"))), "hx-status:422", "target:'closest tr'")

		expect(.hx.status(422, .select(".message")),     "hx-status:422", "select:.message")
		expect(.hx.status(422, .select(".foo, .bar")),   "hx-status:422", "select:'.foo, .bar'")

		expect(.hx.status(422, .push(true)),             "hx-status:422", #"push:'"true"'"#)
		expect(.hx.status(422, .push(false)),            "hx-status:422", "push:false")
		expect(.hx.status(422, .push("/errors")),        "hx-status:422", "push:/errors")

		expect(.hx.status(422, .replace(true)),          "hx-status:422", #"replace:'"true"'"#)
		expect(.hx.status(422, .replace(false)),         "hx-status:422", "replace:false")
		expect(.hx.status(422, .replace("/errors")),     "hx-status:422", "replace:/errors")

		expect(.hx.status(422, .transition()),           "hx-status:422", "transition:true")
		expect(.hx.status(422, .transition(false)),      "hx-status:422", "transition:false")

		expect(.hx.status(422, .target("#errors"), .swap(.innerHTML), .push(false)), "hx-status:422", "target:#errors swap:innerHTML push:false")
	}

	#if DEBUG
	@Test func `hx-status rejects a status outside the range`() async {
		await #expect(processExitsWith: .failure) {
			_ = HTMX.Status(integerLiteral: 42)
		}
	}

	@Test func `hx-status rejects a prefix with three digits`() async {
		await #expect(processExitsWith: .failure) {
			_ = HTMX.Status.prefix(502)
		}
	}
	#endif

	@Test func `Several hx-status attributes render together`() {
		let html = form(.hx.post("/register"), .hx.status(422, .swap(.innerHTML), .target("#errors")), .hx.status(.serverError, .swap(.none))) {}
		#expect(html.write() == ##"<form hx-post="/register" hx-status:422="swap:innerHTML target:#errors" hx-status:5xx="swap:none"></form>"##)
	}

	@Test func `hx-validate`() {
		expect(.hx.validate(true),  "hx-validate", "true")
		expect(.hx.validate(false), "hx-validate", "false")
	}

	@Test func `hx-disable`() {
		expect(.hx.disable(.this), "hx-disable", "this")
		expect(.hx.disable(.find("button")), "hx-disable", "find button")
	}

	@Test func `hx-preserve`() {
		expect(.hx.preserve, "hx-preserve", .empty)
	}

	@Test func `hx-morph-skip`() {
		expect(.hx.morphSkip, "hx-morph-skip", .empty)

		let html = div(.hx.morphSkip) {}
		#expect(html.write() == "<div hx-morph-skip></div>")
	}

	@Test func `hx-morph-skip-children`() {
		expect(.hx.morphSkipChildren, "hx-morph-skip-children", .empty)

		let html = div(.hx.morphSkipChildren) {}
		#expect(html.write() == "<div hx-morph-skip-children></div>")
	}

	@Test func `hx-action`() {
		expect(.hx.action("/"),     "hx-action", "/")
		expect(.hx.action("/test"), "hx-action", "/test")
	}

	@Test func `hx-method`() {
		expect(.hx.method(.get),    "hx-method", "get")
		expect(.hx.method(.post),   "hx-method", "post")
		expect(.hx.method(.put),    "hx-method", "put")
		expect(.hx.method(.patch),  "hx-method", "patch")
		expect(.hx.method(.delete), "hx-method", "delete")
		expect(.hx.method(.query),  "hx-method", "query")
	}

	@Test func `hx-action and hx-method render together`() {
		let html = form(.hx.action("/search"), .hx.method(.query)) {}
		#expect(html.write() == #"<form hx-action="/search" hx-method="query"></form>"#)
	}

	@Test func `hx-config`() {
		expect(.hx.config(.timeout(.seconds(30))),         "hx-config", "timeout:30s")
		expect(.hx.config(.timeout(.milliseconds(1500))),  "hx-config", "timeout:1500ms")
		expect(.hx.config(.timeout(.zero)),                "hx-config", "timeout:0s")

		expect(.hx.config(.credentials(.omit)),            "hx-config", "credentials:omit")
		expect(.hx.config(.credentials(.sameOrigin)),      "hx-config", "credentials:same-origin")
		expect(.hx.config(.credentials(.include)),         "hx-config", "credentials:include")

		expect(.hx.config(.cache(.default)),               "hx-config", "cache:default")
		expect(.hx.config(.cache(.noStore)),               "hx-config", "cache:no-store")
		expect(.hx.config(.cache(.reload)),                "hx-config", "cache:reload")
		expect(.hx.config(.cache(.noCache)),               "hx-config", "cache:no-cache")
		expect(.hx.config(.cache(.forceCache)),            "hx-config", "cache:force-cache")
		expect(.hx.config(.cache(.onlyIfCached)),          "hx-config", "cache:only-if-cached")

		expect(.hx.config(.redirect(.follow)),             "hx-config", "redirect:follow")
		expect(.hx.config(.redirect(.error)),              "hx-config", "redirect:error")
		expect(.hx.config(.redirect(.manual)),             "hx-config", "redirect:manual")

		expect(.hx.config(.referrer("/reports")),          "hx-config", "referrer:/reports")
		expect(.hx.config(.referrer("/reports?ids=1,2")),  "hx-config", "referrer:'/reports?ids=1,2'")
		expect(.hx.config(.referrer("")),                  "hx-config", "referrer:''")

		expect(.hx.config(.integrity("sha384-a/b+c=")),            "hx-config", "integrity:sha384-a/b+c=")
		expect(.hx.config(.integrity("sha256-abc= sha384-def=")),  "hx-config", "integrity:'sha256-abc= sha384-def='")

		expect(.hx.config(.validate(true)),                "hx-config", "validate:true")
		expect(.hx.config(.validate(false)),               "hx-config", "validate:false")
	}

	@Test func `hx-config with several options`() {
		expect(.hx.config(.validate(true), .referrer(""), .cache(.reload), .timeout(.seconds(5))), "hx-config", "validate:true referrer:'' cache:reload timeout:5s")

		let html = button(.hx.get("/report"), .hx.config(.timeout(.seconds(30)), .cache(.noStore))) { "Create" }
		#expect(html.write() == #"<button hx-get="/report" hx-config="timeout:30s cache:no-store">Create</button>"#)
	}
}

// MARK: - Server Sent Events

extension HTMXTests {

	@Test func `sse-connect`() {
		expect(.sse.connect("/"),     "hx-sse:connect", "/")
		expect(.sse.connect("/test"), "hx-sse:connect", "/test")
	}

	@Test func `sse-close`() {
		expect(.sse.close("foo"), "hx-sse:close", "foo")
	}
}

// MARK: -

extension HTMXTests {

	private func expect(_ attribute: Attribute<HTML.Div>, _ name: String, _ value: Attribute<HTML.Div>.Value, sourceLocation: SourceLocation = #_sourceLocation) {
		#expect(attribute.name == name, sourceLocation: sourceLocation)
		#expect(attribute.value == value, sourceLocation: sourceLocation)
	}
}
