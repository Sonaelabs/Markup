//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import enum HTML.HTML
import Testing
import SVG

struct AttributeRenderingTests {

	@Test func renderRectAttributes() {
		#expect(rect(.x(1), .y(2), .width(3), .height(4)).write() == #"<rect x="1" y="2" width="3" height="4" />"#)
		#expect(rect(.x(1), .y(2), .width(30%), .height(4, .cm)).write() == #"<rect x="1" y="2" width="30%" height="4cm" />"#)
	}

	@Test func renderPatternAttributes() {
		#expect(pattern(.x(1), .y(2), .width(3), .height(4)).write() == #"<pattern x="1" y="2" width="3" height="4" />"#)
		#expect(pattern(.x(1, .cm), .y(2, .em), .width(3, .px), .height(4, .mm)).write() == #"<pattern x="1cm" y="2em" width="3px" height="4mm" />"#)
		#expect(pattern(.x(10%), .y(20%), .width(30%), .height(40%)).write() == #"<pattern x="10%" y="20%" width="30%" height="40%" />"#)
	}

	@Test func renderCenter() {
		#expect(circle(.cx(1), .cy(2)).write() == #"<circle cx="1" cy="2" />"#)
		#expect(circle(.cx(1, .cm), .cy(2, .em)).write() == #"<circle cx="1cm" cy="2em" />"#)
		#expect(circle(.cx(10%), .cy(20%)).write() == #"<circle cx="10%" cy="20%" />"#)
	}

	@Test func renderCorner() {
		#expect(rect(.rx(1), .ry(2)).write() == #"<rect rx="1" ry="2" />"#)
		#expect(rect(.rx(1, .cm), .ry(2, .em)).write() == #"<rect rx="1cm" ry="2em" />"#)
		#expect(rect(.rx(10%), .ry(20%)).write() == #"<rect rx="10%" ry="20%" />"#)
	}

	@Test func renderFill() {
		#expect(path(.fill(.none)).write() == #"<path fill="none" />"#)
		#expect(path(.fill(opacity: 0.5)).write() == #"<path fill-opacity="0.5" />"#)
		#expect(path(.fill(opacity: "50%")).write() == #"<path fill-opacity="50%" />"#)

		#expect(path(.fill(rule: .nonzero)).write() == #"<path fill-rule="nonzero" />"#)
		#expect(path(.fill(rule: .evenodd)).write() == #"<path fill-rule="evenodd" />"#)
	}

	@Test func renderLinearGradient() {
		let gradient = linearGradient(.id("sky"), .x1(0%), .x2(100%), .gradientUnits(.userSpaceOnUse), .gradientTransform(.rotate(45))) {
			stop(.offset(0%), .stop(color: "#111111"))
			stop(.offset(100%), .stop(color: .currentColor), .stop(opacity: 0.5))
		}
		#expect(gradient.write() == ##"<linearGradient id="sky" x1="0%" x2="100%" gradientUnits="userSpaceOnUse" gradientTransform="rotate(45)"><stop offset="0%" stop-color="#111111" /><stop offset="100%" stop-color="currentColor" stop-opacity="0.5" /></linearGradient>"##)
	}

	@Test func renderRadialGradient() {
		let gradient = radialGradient(.id("sun"), .cx(50%), .cy(50%), .r(50%), .fx(25%), .fy(30%), .fr(5%), .gradientUnits(.objectBoundingBox), .gradientTransform(.translate(1, 2), .scale(2)), .spreadMethod(.reflect)) {
			stop(.offset(0), .stop(color: "white"))
			stop(.offset(0.5), .stop(color: .rgb(255, 0, 0)), .stop(opacity: "50%"))
		}
		#expect(gradient.write() == #"<radialGradient id="sun" cx="50%" cy="50%" r="50%" fx="25%" fy="30%" fr="5%" gradientUnits="objectBoundingBox" gradientTransform="translate(1 2) scale(2)" spreadMethod="reflect"><stop offset="0" stop-color="white" /><stop offset="0.5" stop-color="rgb(255 0 0)" stop-opacity="50%" /></radialGradient>"#)
	}

	@Test func renderFocalPoint() {
		#expect(radialGradient(.fx(1), .fy(2), .fr(3)).write() == #"<radialGradient fx="1" fy="2" fr="3" />"#)
		#expect(radialGradient(.fx(1, .cm), .fy(2, .em), .fr(3, .px)).write() == #"<radialGradient fx="1cm" fy="2em" fr="3px" />"#)
		#expect(radialGradient(.fx(10%), .fy(20%), .fr(30%)).write() == #"<radialGradient fx="10%" fy="20%" fr="30%" />"#)
	}

	@Test func renderGradientUnits() {
		#expect(linearGradient(.gradientUnits(.userSpaceOnUse)).write() == #"<linearGradient gradientUnits="userSpaceOnUse" />"#)
		#expect(linearGradient(.gradientUnits(.objectBoundingBox)).write() == #"<linearGradient gradientUnits="objectBoundingBox" />"#)
	}

	@Test func renderSpreadMethod() {
		#expect(linearGradient(.spreadMethod(.pad)).write() == #"<linearGradient spreadMethod="pad" />"#)
		#expect(linearGradient(.spreadMethod(.reflect)).write() == #"<linearGradient spreadMethod="reflect" />"#)
		#expect(linearGradient(.spreadMethod(.repeat)).write() == #"<linearGradient spreadMethod="repeat" />"#)
	}

	@Test func renderHref() {
		#expect(a(.href("#icon")).write() == ##"<a href="#icon"></a>"##)
		#expect(use(.href("#icon")).write() == ##"<use href="#icon" />"##)
		#expect(image(.href("#icon")).write() == ##"<image href="#icon" />"##)
		#expect(textPath(.href("#icon")).write() == ##"<textPath href="#icon" />"##)
		#expect(mpath(.href("#icon")).write() == ##"<mpath href="#icon" />"##)
		#expect(pattern(.href("#icon")).write() == ##"<pattern href="#icon" />"##)
		#expect(linearGradient(.href("#icon")).write() == ##"<linearGradient href="#icon" />"##)
		#expect(radialGradient(.href("#icon")).write() == ##"<radialGradient href="#icon" />"##)

		#expect(a(.href("/rooms?view=week&sort=asc")).write() == #"<a href="/rooms?view=week&amp;sort=asc"></a>"#)
	}

	@Test func renderLinear() {
		#expect(line(.x1(1), .y1(2)).write() == #"<line x1="1" y1="2" />"#)
		#expect(line(.x1(1, .cm), .y1(2, .em)).write() == #"<line x1="1cm" y1="2em" />"#)
		#expect(line(.x1(10%), .y1(20%)).write() == #"<line x1="10%" y1="20%" />"#)

		#expect(line(.x2(1), .y2(2)).write() == #"<line x2="1" y2="2" />"#)
		#expect(line(.x2(1, .cm), .y2(2, .em)).write() == #"<line x2="1cm" y2="2em" />"#)
		#expect(line(.x2(10%), .y2(20%)).write() == #"<line x2="10%" y2="20%" />"#)
	}

	@Test func renderOpacity() {
		#expect(g(.opacity(0.5)).write() == #"<g opacity="0.5" />"#)
		#expect(g(.opacity("50%")).write() == #"<g opacity="50%" />"#)
		#expect(a(.opacity(0.5)).write() == #"<a opacity="0.5"></a>"#)
	}

	@Test func renderOrigin() {
		#expect(rect(.x(1), .y(2)).write() == #"<rect x="1" y="2" />"#)
		#expect(rect(.x(1, .cm), .y(2, .em)).write() == #"<rect x="1cm" y="2em" />"#)
		#expect(rect(.x(10%), .y(20%)).write() == #"<rect x="10%" y="20%" />"#)

		#expect(pattern(.x(1), .y(2)).write() == #"<pattern x="1" y="2" />"#)
		#expect(pattern(.x(1, .cm), .y(2, .em)).write() == #"<pattern x="1cm" y="2em" />"#)
		#expect(pattern(.x(10%), .y(20%)).write() == #"<pattern x="10%" y="20%" />"#)
	}

	@Test func renderPoints() {
		#expect(polygon(.points("0,0 10,0 5,10")).write() == #"<polygon points="0,0 10,0 5,10" />"#)
	}

	@Test func renderRadius() {
		#expect(circle(.r(1)).write() == #"<circle r="1" />"#)
		#expect(circle(.r(1, .cm)).write() == #"<circle r="1cm" />"#)
		#expect(circle(.r(10%)).write() == #"<circle r="10%" />"#)

		#expect(radialGradient(.r(1)).write() == #"<radialGradient r="1" />"#)
		#expect(radialGradient(.r(1, .cm)).write() == #"<radialGradient r="1cm" />"#)
		#expect(radialGradient(.r(10%)).write() == #"<radialGradient r="10%" />"#)
	}

	@Test func renderSize() {
		#expect(rect(.width(1), .height(2)).write() == #"<rect width="1" height="2" />"#)
		#expect(rect(.width(1, .cm), .height(2, .em)).write() == #"<rect width="1cm" height="2em" />"#)
		#expect(rect(.width(10%), .height(20%)).write() == #"<rect width="10%" height="20%" />"#)

		#expect(pattern(.width(1), .height(2)).write() == #"<pattern width="1" height="2" />"#)
		#expect(pattern(.width(1, .cm), .height(2, .em)).write() == #"<pattern width="1cm" height="2em" />"#)
		#expect(pattern(.width(10%), .height(20%)).write() == #"<pattern width="10%" height="20%" />"#)
	}

	@Test func renderStroke() {
		#expect(path(.stroke(.currentColor)).write() == #"<path stroke="currentColor" />"#)
		#expect(path(.stroke(dashArray: "4 2")).write() == #"<path stroke-dasharray="4 2" />"#)
		#expect(path(.stroke(dashOffset: "1")).write() == #"<path stroke-dashoffset="1" />"#)
		#expect(path(.stroke(miterLimit: "4")).write() == #"<path stroke-miterlimit="4" />"#)
		#expect(path(.stroke(opacity: 0.5)).write() == #"<path stroke-opacity="0.5" />"#)
		#expect(path(.stroke(width: 1.5)).write() == #"<path stroke-width="1.5" />"#)
		#expect(path(.stroke(width: 10%)).write() == #"<path stroke-width="10%" />"#)

		#expect(path(.stroke(lineCap: .butt)).write() == #"<path stroke-linecap="butt" />"#)
		#expect(path(.stroke(lineCap: .round)).write() == #"<path stroke-linecap="round" />"#)
		#expect(path(.stroke(lineCap: .square)).write() == #"<path stroke-linecap="square" />"#)

		#expect(path(.stroke(lineJoin: .miter)).write() == #"<path stroke-linejoin="miter" />"#)
		#expect(path(.stroke(lineJoin: .round)).write() == #"<path stroke-linejoin="round" />"#)
		#expect(path(.stroke(lineJoin: .bevel)).write() == #"<path stroke-linejoin="bevel" />"#)
		#expect(path(.stroke(lineJoin: .arcs)).write() == #"<path stroke-linejoin="arcs" />"#)
		#expect(path(.stroke(lineJoin: .miterClip)).write() == #"<path stroke-linejoin="miter-clip" />"#)
	}

	@Test func renderTransform() {
		#expect(g(.transform(.translate(10))).write() == #"<g transform="translate(10)" />"#)
		#expect(g(.transform(.translate(10, 20))).write() == #"<g transform="translate(10 20)" />"#)
		#expect(g(.transform(.scale(2))).write() == #"<g transform="scale(2)" />"#)
		#expect(g(.transform(.scale(2, 0.5))).write() == #"<g transform="scale(2 0.5)" />"#)
		#expect(g(.transform(.rotate(45))).write() == #"<g transform="rotate(45)" />"#)
		#expect(g(.transform(.rotate(45, around: 12, 12))).write() == #"<g transform="rotate(45 12 12)" />"#)
		#expect(g(.transform(.skewX(10))).write() == #"<g transform="skewX(10)" />"#)
		#expect(g(.transform(.skewY(10))).write() == #"<g transform="skewY(10)" />"#)
		#expect(g(.transform(.matrix(1, 0, 0, 1, 10, 20))).write() == #"<g transform="matrix(1 0 0 1 10 20)" />"#)

		#expect(g(.transform("rotate(45, 12, 12)")).write() == #"<g transform="rotate(45, 12, 12)" />"#)
	}

	@Test func renderTransformWithVariables() {
		let x = 10.0
		let y = -2.5
		#expect(g(.transform(.translate(x, y))).write() == #"<g transform="translate(10 -2.5)" />"#)
	}

	@Test func renderTransformsInOrder() {
		#expect(use(.href("#icon"), .transform(.translate(10, 20), .rotate(45))).write() == ##"<use href="#icon" transform="translate(10 20) rotate(45)" />"##)
		#expect(use(.href("#icon"), .transform(.rotate(45), .translate(10, 20))).write() == ##"<use href="#icon" transform="rotate(45) translate(10 20)" />"##)
	}

	@Test func renderTransformOnEveryElement() {
		#expect(a(.transform(.scale(2))).write() == #"<a transform="scale(2)"></a>"#)
		#expect(circle(.transform(.scale(2))).write() == #"<circle transform="scale(2)" />"#)
		#expect(clipPath(.transform(.scale(2))).write() == #"<clipPath transform="scale(2)" />"#)
		#expect(defs(.transform(.scale(2))).write() == #"<defs transform="scale(2)" />"#)
		#expect(ellipse(.transform(.scale(2))).write() == #"<ellipse transform="scale(2)" />"#)
		#expect(g(.transform(.scale(2))).write() == #"<g transform="scale(2)" />"#)
		#expect(image(.transform(.scale(2))).write() == #"<image transform="scale(2)" />"#)
		#expect(line(.transform(.scale(2))).write() == #"<line transform="scale(2)" />"#)
		#expect(path(.transform(.scale(2))).write() == #"<path transform="scale(2)" />"#)
		#expect(polygon(.transform(.scale(2))).write() == #"<polygon transform="scale(2)" />"#)
		#expect(polyline(.transform(.scale(2))).write() == #"<polyline transform="scale(2)" />"#)
		#expect(rect(.transform(.scale(2))).write() == #"<rect transform="scale(2)" />"#)
		#expect(`switch`(.transform(.scale(2))).write() == #"<switch transform="scale(2)" />"#)
		#expect(text(.transform(.scale(2))).write() == #"<text transform="scale(2)" />"#)
		#expect(use(.transform(.scale(2))).write() == #"<use transform="scale(2)" />"#)
	}

	@Test func renderViewBox() {
		#expect(symbol(.viewBox(-1, 0, 24, 16)).write() == #"<symbol viewBox="-1 0 24 16" />"#)
		#expect(symbol(.viewBox(0, 0, 24.5, 24)).write() == #"<symbol viewBox="0 0 24.5 24" />"#)
		#expect(symbol(.viewBox(-0.5, -1.0, 24.0, 16.25)).write() == #"<symbol viewBox="-0.5 -1 24 16.25" />"#)
	}

	@Test func renderViewBoxVariables() {
		let size: Int = 24
		let width: Double = 24.5
		let height: Double = 24
		#expect(symbol(.viewBox(0, 0, size, size)).write() == #"<symbol viewBox="0 0 24 24" />"#)
		#expect(symbol(.viewBox(0, 0, width, height)).write() == #"<symbol viewBox="0 0 24.5 24" />"#)
	}

	@Test func renderSVGAttributes() {
		#expect(svg(.preserveAspectRatio("xMidYMid meet")).write() == #"<svg preserveAspectRatio="xMidYMid meet" />"#)
		#expect(svg(.xmlns, .viewBox(0, 0, 24.5, 24)).write() == #"<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24.5 24" />"#)
		#expect(svg(.xmlns("http://www.w3.org/2000/svg")).write() == #"<svg xmlns="http://www.w3.org/2000/svg" />"#)
	}

	@Test func renderPathData() {
		#expect(path(.d("M0 0L10 10Z")).write() == #"<path d="M0 0L10 10Z" />"#)
	}

	@Test func renderLength() {
		#expect(rect(.x(1, .px)).write() == #"<rect x="1px" />"#)
		#expect(rect(.x(1, .pt)).write() == #"<rect x="1pt" />"#)
		#expect(rect(.x(1, .pc)).write() == #"<rect x="1pc" />"#)
		#expect(rect(.x(1, .in)).write() == #"<rect x="1in" />"#)
		#expect(rect(.x(1, .cm)).write() == #"<rect x="1cm" />"#)
		#expect(rect(.x(1, .mm)).write() == #"<rect x="1mm" />"#)
		#expect(rect(.x(1, .Q)).write() == #"<rect x="1Q" />"#)

		#expect(rect(.x(1, .em)).write() == #"<rect x="1em" />"#)
		#expect(rect(.x(1, .ex)).write() == #"<rect x="1ex" />"#)
		#expect(rect(.x(1, .ch)).write() == #"<rect x="1ch" />"#)
		#expect(rect(.x(1, .cap)).write() == #"<rect x="1cap" />"#)
		#expect(rect(.x(1, .rem)).write() == #"<rect x="1rem" />"#)

		#expect(rect(.x(1, .vw)).write() == #"<rect x="1vw" />"#)
		#expect(rect(.x(1, .vh)).write() == #"<rect x="1vh" />"#)
		#expect(rect(.x(1, .vmin)).write() == #"<rect x="1vmin" />"#)
		#expect(rect(.x(1, .vmax)).write() == #"<rect x="1vmax" />"#)
	}

	@Test func renderPaint() {
		#expect(path(.fill(.none)).write() == #"<path fill="none" />"#)
		#expect(path(.fill(.transparent)).write() == #"<path fill="transparent" />"#)
		#expect(path(.fill(.currentColor)).write() == #"<path fill="currentColor" />"#)

		#expect(path(.fill(.inherit)).write() == #"<path fill="inherit" />"#)
		#expect(path(.fill(.initial)).write() == #"<path fill="initial" />"#)
		#expect(path(.fill(.unset)).write() == #"<path fill="unset" />"#)
		#expect(path(.fill(.revert)).write() == #"<path fill="revert" />"#)
		#expect(path(.fill(.revertLayer)).write() == #"<path fill="revert-layer" />"#)

		#expect(path(.fill(.rgb(255, 0, 0))).write() == #"<path fill="rgb(255 0 0)" />"#)
		#expect(path(.fill(.rgb(100%, 0%, 50%))).write() == #"<path fill="rgb(100% 0% 50%)" />"#)
		#expect(path(.fill(.rgb(255, 0, 0, 0.5))).write() == #"<path fill="rgb(255 0 0 / 0.5)" />"#)
		#expect(path(.fill(.rgb(255, 0, 0, 50%))).write() == #"<path fill="rgb(255 0 0 / 50%)" />"#)

		#expect(path(.fill("#ff0000")).write() == ##"<path fill="#ff0000" />"##)
	}

	@Test func renderReferences() {
		#expect(g(.clipPath("frame"), .mask("fade"), .filter("blur")).write() == #"<g clip-path="url(#frame)" mask="url(#fade)" filter="url(#blur)" />"#)
		#expect(path(.d("M0 0 L10 10"), .marker(end: "arrow"), .fill(.reference("sky"))).write() == #"<path d="M0 0 L10 10" marker-end="url(#arrow)" fill="url(#sky)" />"#)
		#expect(line(.marker(start: "dot"), .marker(mid: "tick"), .marker(end: "arrow")).write() == #"<line marker-start="url(#dot)" marker-mid="url(#tick)" marker-end="url(#arrow)" />"#)
		#expect(path(.stroke(.reference("sky"))).write() == #"<path stroke="url(#sky)" />"#)
	}

	@Test func renderReferencesWithVariables() {
		let id: HTML.Identifier = "sky"
		#expect(linearGradient(.id(id)).write() == #"<linearGradient id="sky" />"#)
		#expect(rect(.fill(.reference(id))).write() == #"<rect fill="url(#sky)" />"#)
	}

	@Test func renderClipPathOnEveryElement() {
		#expect(svg(.clipPath("frame")).write() == #"<svg clip-path="url(#frame)" />"#)
		#expect(a(.clipPath("frame")).write() == #"<a clip-path="url(#frame)"></a>"#)
		#expect(circle(.clipPath("frame")).write() == #"<circle clip-path="url(#frame)" />"#)
		#expect(ellipse(.clipPath("frame")).write() == #"<ellipse clip-path="url(#frame)" />"#)
		#expect(g(.clipPath("frame")).write() == #"<g clip-path="url(#frame)" />"#)
		#expect(image(.clipPath("frame")).write() == #"<image clip-path="url(#frame)" />"#)
		#expect(line(.clipPath("frame")).write() == #"<line clip-path="url(#frame)" />"#)
		#expect(path(.clipPath("frame")).write() == #"<path clip-path="url(#frame)" />"#)
		#expect(polygon(.clipPath("frame")).write() == #"<polygon clip-path="url(#frame)" />"#)
		#expect(polyline(.clipPath("frame")).write() == #"<polyline clip-path="url(#frame)" />"#)
		#expect(rect(.clipPath("frame")).write() == #"<rect clip-path="url(#frame)" />"#)
		#expect(`switch`(.clipPath("frame")).write() == #"<switch clip-path="url(#frame)" />"#)
		#expect(text(.clipPath("frame")).write() == #"<text clip-path="url(#frame)" />"#)
		#expect(use(.clipPath("frame")).write() == #"<use clip-path="url(#frame)" />"#)
	}

	@Test func renderMarkerOnEveryElement() {
		#expect(line(.marker(end: "arrow")).write() == #"<line marker-end="url(#arrow)" />"#)
		#expect(path(.marker(end: "arrow")).write() == #"<path marker-end="url(#arrow)" />"#)
		#expect(polygon(.marker(end: "arrow")).write() == #"<polygon marker-end="url(#arrow)" />"#)
		#expect(polyline(.marker(end: "arrow")).write() == #"<polyline marker-end="url(#arrow)" />"#)
	}

	@Test func renderSharedAttributes() {
		#expect(g(.id("grid"), .class("lines")).write() == #"<g id="grid" class="lines" />"#)
		#expect(linearGradient(.id("sky")).write() == #"<linearGradient id="sky" />"#)

		#expect(path(.class("thin", "dashed")).write() == #"<path class="thin dashed" />"#)
		#expect(path(.class(["thin", "dashed"])).write() == #"<path class="thin dashed" />"#)

		#expect(text(.lang("de-DE")).write() == #"<text lang="de-DE" />"#)
		#expect(path(.tabIndex(0)).write() == #"<path tabindex="0" />"#)
		#expect(path(.autofocus).write() == #"<path autofocus />"#)
		#expect(path(.data("series", value: "a")).write() == #"<path data-series="a" />"#)
	}

	@Test func renderAccessibilityAttributes() {
		#expect(path(.role(.img), .aria.label("Arrow")).write() == #"<path role="img" aria-label="Arrow" />"#)
		#expect(g(.aria.labelled(by: "name", "unit")).write() == #"<g aria-labelledby="name unit" />"#)
		#expect(g(.aria.hidden).write() == #"<g aria-hidden="true" />"#)
	}

	@Test func renderSharedAttributesOnRoot() {
		#expect(svg(.id("logo"), .role(.img), .hidden, .viewBox(0, 0, 24, 24)).write() == #"<svg id="logo" role="img" hidden viewBox="0 0 24 24" />"#)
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
			_ = rect(.x(1), .y(2), .x(3)).write()
		}

		let message = String(decoding: try #require(result).standardErrorContent, as: UTF8.self)

		#expect(message.contains("The element `rect` must not have more than one `x` attribute"))
	}
	#endif
}
