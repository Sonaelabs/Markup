//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import enum HTML.HTML
import Testing
import SVG

struct AttributeRenderingTests {

	@Test func renderRectAttributes() {
		#expect(rect(.x(1), .y(2), .width(3), .height(4)).draw() == #"<rect x="1" y="2" width="3" height="4" />"#)
		#expect(rect(.x(1), .y(2), .width(30%), .height(4, .cm)).draw() == #"<rect x="1" y="2" width="30%" height="4cm" />"#)
	}

	@Test func renderPatternAttributes() {
		#expect(pattern(.x(1), .y(2), .width(3), .height(4)).draw() == #"<pattern x="1" y="2" width="3" height="4" />"#)
		#expect(pattern(.x(1, .cm), .y(2, .em), .width(3, .px), .height(4, .mm)).draw() == #"<pattern x="1cm" y="2em" width="3px" height="4mm" />"#)
		#expect(pattern(.x(10%), .y(20%), .width(30%), .height(40%)).draw() == #"<pattern x="10%" y="20%" width="30%" height="40%" />"#)
	}

	@Test func renderCenter() {
		#expect(circle(.cx(1), .cy(2)).draw() == #"<circle cx="1" cy="2" />"#)
		#expect(circle(.cx(1, .cm), .cy(2, .em)).draw() == #"<circle cx="1cm" cy="2em" />"#)
		#expect(circle(.cx(10%), .cy(20%)).draw() == #"<circle cx="10%" cy="20%" />"#)
	}

	@Test func renderCorner() {
		#expect(rect(.rx(1), .ry(2)).draw() == #"<rect rx="1" ry="2" />"#)
		#expect(rect(.rx(1, .cm), .ry(2, .em)).draw() == #"<rect rx="1cm" ry="2em" />"#)
		#expect(rect(.rx(10%), .ry(20%)).draw() == #"<rect rx="10%" ry="20%" />"#)
	}

	@Test func renderFill() {
		#expect(path(.fill(.none)).draw() == #"<path fill="none" />"#)
		#expect(path(.fill(opacity: 0.5)).draw() == #"<path fill-opacity="0.5" />"#)
		#expect(path(.fill(opacity: "50%")).draw() == #"<path fill-opacity="50%" />"#)

		#expect(path(.fill(rule: .nonzero)).draw() == #"<path fill-rule="nonzero" />"#)
		#expect(path(.fill(rule: .evenodd)).draw() == #"<path fill-rule="evenodd" />"#)
	}

	@Test func renderHref() {
		#expect(a(.href("#icon")).draw() == ##"<a href="#icon" />"##)
		#expect(use(.href("#icon")).draw() == ##"<use href="#icon" />"##)
		#expect(image(.href("#icon")).draw() == ##"<image href="#icon" />"##)
		#expect(textPath(.href("#icon")).draw() == ##"<textPath href="#icon" />"##)
		#expect(mpath(.href("#icon")).draw() == ##"<mpath href="#icon" />"##)
		#expect(pattern(.href("#icon")).draw() == ##"<pattern href="#icon" />"##)
		#expect(linearGradient(.href("#icon")).draw() == ##"<linearGradient href="#icon" />"##)
		#expect(radialGradient(.href("#icon")).draw() == ##"<radialGradient href="#icon" />"##)

		#expect(a(.href("/rooms?view=week&sort=asc")).draw() == #"<a href="/rooms?view=week&amp;sort=asc" />"#)
	}

	@Test func renderLinear() {
		#expect(line(.x1(1), .y1(2)).draw() == #"<line x1="1" y1="2" />"#)
		#expect(line(.x1(1, .cm), .y1(2, .em)).draw() == #"<line x1="1cm" y1="2em" />"#)
		#expect(line(.x1(10%), .y1(20%)).draw() == #"<line x1="10%" y1="20%" />"#)

		#expect(line(.x2(1), .y2(2)).draw() == #"<line x2="1" y2="2" />"#)
		#expect(line(.x2(1, .cm), .y2(2, .em)).draw() == #"<line x2="1cm" y2="2em" />"#)
		#expect(line(.x2(10%), .y2(20%)).draw() == #"<line x2="10%" y2="20%" />"#)
	}

	@Test func renderOpacity() {
		#expect(g(.opacity(0.5)).draw() == #"<g opacity="0.5" />"#)
		#expect(g(.opacity("50%")).draw() == #"<g opacity="50%" />"#)
	}

	@Test func renderOrigin() {
		#expect(rect(.x(1), .y(2)).draw() == #"<rect x="1" y="2" />"#)
		#expect(rect(.x(1, .cm), .y(2, .em)).draw() == #"<rect x="1cm" y="2em" />"#)
		#expect(rect(.x(10%), .y(20%)).draw() == #"<rect x="10%" y="20%" />"#)

		#expect(pattern(.x(1), .y(2)).draw() == #"<pattern x="1" y="2" />"#)
		#expect(pattern(.x(1, .cm), .y(2, .em)).draw() == #"<pattern x="1cm" y="2em" />"#)
		#expect(pattern(.x(10%), .y(20%)).draw() == #"<pattern x="10%" y="20%" />"#)
	}

	@Test func renderPoints() {
		#expect(polygon(.points("0,0 10,0 5,10")).draw() == #"<polygon points="0,0 10,0 5,10" />"#)
	}

	@Test func renderRadius() {
		#expect(circle(.r(1)).draw() == #"<circle r="1" />"#)
		#expect(circle(.r(1, .cm)).draw() == #"<circle r="1cm" />"#)
		#expect(circle(.r(10%)).draw() == #"<circle r="10%" />"#)

		#expect(radialGradient(.r(1)).draw() == #"<radialGradient r="1" />"#)
		#expect(radialGradient(.r(1, .cm)).draw() == #"<radialGradient r="1cm" />"#)
		#expect(radialGradient(.r(10%)).draw() == #"<radialGradient r="10%" />"#)
	}

	@Test func renderSize() {
		#expect(rect(.width(1), .height(2)).draw() == #"<rect width="1" height="2" />"#)
		#expect(rect(.width(1, .cm), .height(2, .em)).draw() == #"<rect width="1cm" height="2em" />"#)
		#expect(rect(.width(10%), .height(20%)).draw() == #"<rect width="10%" height="20%" />"#)

		#expect(pattern(.width(1), .height(2)).draw() == #"<pattern width="1" height="2" />"#)
		#expect(pattern(.width(1, .cm), .height(2, .em)).draw() == #"<pattern width="1cm" height="2em" />"#)
		#expect(pattern(.width(10%), .height(20%)).draw() == #"<pattern width="10%" height="20%" />"#)
	}

	@Test func renderStroke() {
		#expect(path(.stroke(.currentColor)).draw() == #"<path stroke="currentColor" />"#)
		#expect(path(.stroke(dashArray: "4 2")).draw() == #"<path stroke-dasharray="4 2" />"#)
		#expect(path(.stroke(dashOffset: "1")).draw() == #"<path stroke-dashoffset="1" />"#)
		#expect(path(.stroke(miterLimit: "4")).draw() == #"<path stroke-miterlimit="4" />"#)
		#expect(path(.stroke(opacity: 0.5)).draw() == #"<path stroke-opacity="0.5" />"#)
		#expect(path(.stroke(width: 1.5)).draw() == #"<path stroke-width="1.5" />"#)
		#expect(path(.stroke(width: 10%)).draw() == #"<path stroke-width="10%" />"#)

		#expect(path(.stroke(lineCap: .butt)).draw() == #"<path stroke-linecap="butt" />"#)
		#expect(path(.stroke(lineCap: .round)).draw() == #"<path stroke-linecap="round" />"#)
		#expect(path(.stroke(lineCap: .square)).draw() == #"<path stroke-linecap="square" />"#)

		#expect(path(.stroke(lineJoin: .miter)).draw() == #"<path stroke-linejoin="miter" />"#)
		#expect(path(.stroke(lineJoin: .round)).draw() == #"<path stroke-linejoin="round" />"#)
		#expect(path(.stroke(lineJoin: .bevel)).draw() == #"<path stroke-linejoin="bevel" />"#)
		#expect(path(.stroke(lineJoin: .arcs)).draw() == #"<path stroke-linejoin="arcs" />"#)
		#expect(path(.stroke(lineJoin: .miterClip)).draw() == #"<path stroke-linejoin="miter-clip" />"#)
	}

	@Test func renderTransform() {
		#expect(g(.transform(.translate(10))).draw() == #"<g transform="translate(10)" />"#)
		#expect(g(.transform(.translate(10, 20))).draw() == #"<g transform="translate(10 20)" />"#)
		#expect(g(.transform(.scale(2))).draw() == #"<g transform="scale(2)" />"#)
		#expect(g(.transform(.scale(2, 0.5))).draw() == #"<g transform="scale(2 0.5)" />"#)
		#expect(g(.transform(.rotate(45))).draw() == #"<g transform="rotate(45)" />"#)
		#expect(g(.transform(.rotate(45, around: 12, 12))).draw() == #"<g transform="rotate(45 12 12)" />"#)
		#expect(g(.transform(.skewX(10))).draw() == #"<g transform="skewX(10)" />"#)
		#expect(g(.transform(.skewY(10))).draw() == #"<g transform="skewY(10)" />"#)
		#expect(g(.transform(.matrix(1, 0, 0, 1, 10, 20))).draw() == #"<g transform="matrix(1 0 0 1 10 20)" />"#)

		#expect(g(.transform("rotate(45, 12, 12)")).draw() == #"<g transform="rotate(45, 12, 12)" />"#)
	}

	@Test func renderTransformWithVariables() {
		let x = 10.0
		let y = -2.5
		#expect(g(.transform(.translate(x, y))).draw() == #"<g transform="translate(10 -2.5)" />"#)
	}

	@Test func renderTransformsInOrder() {
		#expect(use(.href("#icon"), .transform(.translate(10, 20), .rotate(45))).draw() == ##"<use href="#icon" transform="translate(10 20) rotate(45)" />"##)
		#expect(use(.href("#icon"), .transform(.rotate(45), .translate(10, 20))).draw() == ##"<use href="#icon" transform="rotate(45) translate(10 20)" />"##)
	}

	@Test func renderTransformOnEveryElement() {
		#expect(a(.transform(.scale(2))).draw() == #"<a transform="scale(2)" />"#)
		#expect(circle(.transform(.scale(2))).draw() == #"<circle transform="scale(2)" />"#)
		#expect(clipPath(.transform(.scale(2))).draw() == #"<clipPath transform="scale(2)" />"#)
		#expect(defs(.transform(.scale(2))).draw() == #"<defs transform="scale(2)" />"#)
		#expect(ellipse(.transform(.scale(2))).draw() == #"<ellipse transform="scale(2)" />"#)
		#expect(g(.transform(.scale(2))).draw() == #"<g transform="scale(2)" />"#)
		#expect(image(.transform(.scale(2))).draw() == #"<image transform="scale(2)" />"#)
		#expect(line(.transform(.scale(2))).draw() == #"<line transform="scale(2)" />"#)
		#expect(path(.transform(.scale(2))).draw() == #"<path transform="scale(2)" />"#)
		#expect(polygon(.transform(.scale(2))).draw() == #"<polygon transform="scale(2)" />"#)
		#expect(polyline(.transform(.scale(2))).draw() == #"<polyline transform="scale(2)" />"#)
		#expect(rect(.transform(.scale(2))).draw() == #"<rect transform="scale(2)" />"#)
		#expect(`switch`(.transform(.scale(2))).draw() == #"<switch transform="scale(2)" />"#)
		#expect(text(.transform(.scale(2))).draw() == #"<text transform="scale(2)" />"#)
		#expect(use(.transform(.scale(2))).draw() == #"<use transform="scale(2)" />"#)
	}

	@Test func renderViewBox() {
		#expect(symbol(.viewBox(-1, 0, 24, 16)).draw() == #"<symbol viewBox="-1 0 24 16" />"#)
	}

	@Test func renderSVGAttributes() {
		#expect(svg(.preserveAspectRatio("xMidYMid meet")).draw() == #"<svg preserveAspectRatio="xMidYMid meet" />"#)
		#expect(svg(.xmlns("http://www.w3.org/2000/svg")).draw() == #"<svg xmlns="http://www.w3.org/2000/svg" />"#)
	}

	@Test func renderPathData() {
		#expect(path(.d("M0 0L10 10Z")).draw() == #"<path d="M0 0L10 10Z" />"#)
	}

	@Test func renderLength() {
		#expect(rect(.x(1, .px)).draw() == #"<rect x="1px" />"#)
		#expect(rect(.x(1, .pt)).draw() == #"<rect x="1pt" />"#)
		#expect(rect(.x(1, .pc)).draw() == #"<rect x="1pc" />"#)
		#expect(rect(.x(1, .in)).draw() == #"<rect x="1in" />"#)
		#expect(rect(.x(1, .cm)).draw() == #"<rect x="1cm" />"#)
		#expect(rect(.x(1, .mm)).draw() == #"<rect x="1mm" />"#)
		#expect(rect(.x(1, .Q)).draw() == #"<rect x="1Q" />"#)

		#expect(rect(.x(1, .em)).draw() == #"<rect x="1em" />"#)
		#expect(rect(.x(1, .ex)).draw() == #"<rect x="1ex" />"#)
		#expect(rect(.x(1, .ch)).draw() == #"<rect x="1ch" />"#)
		#expect(rect(.x(1, .cap)).draw() == #"<rect x="1cap" />"#)
		#expect(rect(.x(1, .rem)).draw() == #"<rect x="1rem" />"#)

		#expect(rect(.x(1, .vw)).draw() == #"<rect x="1vw" />"#)
		#expect(rect(.x(1, .vh)).draw() == #"<rect x="1vh" />"#)
		#expect(rect(.x(1, .vmin)).draw() == #"<rect x="1vmin" />"#)
		#expect(rect(.x(1, .vmax)).draw() == #"<rect x="1vmax" />"#)
	}

	@Test func renderPaint() {
		#expect(path(.fill(.none)).draw() == #"<path fill="none" />"#)
		#expect(path(.fill(.transparent)).draw() == #"<path fill="transparent" />"#)
		#expect(path(.fill(.currentColor)).draw() == #"<path fill="currentColor" />"#)

		#expect(path(.fill(.inherit)).draw() == #"<path fill="inherit" />"#)
		#expect(path(.fill(.initial)).draw() == #"<path fill="initial" />"#)
		#expect(path(.fill(.unset)).draw() == #"<path fill="unset" />"#)
		#expect(path(.fill(.revert)).draw() == #"<path fill="revert" />"#)
		#expect(path(.fill(.revertLayer)).draw() == #"<path fill="revert-layer" />"#)

		#expect(path(.fill(.rgb(255, 0, 0))).draw() == #"<path fill="rgb(255 0 0)" />"#)
		#expect(path(.fill(.rgb(100%, 0%, 50%))).draw() == #"<path fill="rgb(100% 0% 50%)" />"#)
		#expect(path(.fill(.rgb(255, 0, 0, 0.5))).draw() == #"<path fill="rgb(255 0 0 / 0.5)" />"#)
		#expect(path(.fill(.rgb(255, 0, 0, 50%))).draw() == #"<path fill="rgb(255 0 0 / 50%)" />"#)

		#expect(path(.fill("#ff0000")).draw() == ##"<path fill="#ff0000" />"##)
	}

	@Test func renderSharedAttributes() {
		#expect(g(.id("grid"), .class("lines")).draw() == #"<g id="grid" class="lines" />"#)
		#expect(linearGradient(.id("sky")).draw() == #"<linearGradient id="sky" />"#)

		#expect(path(.class("thin", "dashed")).draw() == #"<path class="thin dashed" />"#)
		#expect(path(.class(["thin", "dashed"])).draw() == #"<path class="thin dashed" />"#)

		#expect(text(.lang("de-DE")).draw() == #"<text lang="de-DE" />"#)
		#expect(path(.tabIndex(0)).draw() == #"<path tabindex="0" />"#)
		#expect(path(.autofocus).draw() == #"<path autofocus />"#)
		#expect(path(.data("series", value: "a")).draw() == #"<path data-series="a" />"#)
	}

	@Test func renderAccessibilityAttributes() {
		#expect(path(.role(.img), .aria.label("Arrow")).draw() == #"<path role="img" aria-label="Arrow" />"#)
		#expect(g(.aria.labelled(by: "name", "unit")).draw() == #"<g aria-labelledby="name unit" />"#)
		#expect(g(.aria.hidden).draw() == #"<g aria-hidden="true" />"#)
	}

	@Test func renderSharedAttributesOnRoot() {
		#expect(svg(.id("logo"), .role(.img), .hidden, .viewBox(0, 0, 24, 24)).draw() == #"<svg id="logo" role="img" hidden viewBox="0 0 24 24" />"#)
	}

	@Test func childElementsAreNotHTMLTags() {
		let root: Any.Type = SVG.self
		let child: Any.Type = SVG.G.self

		#expect(root is any HTML.Tag.Type)
		#expect(!(child is any HTML.Tag.Type))
	}

	#if DEBUG
	@Test func rejectsDuplicateAttributes() async throws {
		let result = await #expect(processExitsWith: .failure, observing: [\.standardErrorContent]) {
			_ = rect(.x(1), .y(2), .x(3)).draw()
		}

		let message = String(decoding: try #require(result).standardErrorContent, as: UTF8.self)

		#expect(message.contains("The element `rect` must not have more than one `x` attribute"))
	}
	#endif
}
