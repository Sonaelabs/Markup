//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

import Testing
import SVG

struct TagRenderingTests {

	@Test func renderAllElements() {
		#expect(svg {}.write() == "<svg />")

		#expect(animate {}.write() == "<animate />")
		#expect(animateMotion {}.write() == "<animateMotion />")
		#expect(animateTransform {}.write() == "<animateTransform />")
		#expect(mpath {}.write() == "<mpath />")
		#expect(`set` {}.write() == "<set />")

		#expect(circle {}.write() == "<circle />")
		#expect(ellipse {}.write() == "<ellipse />")
		#expect(line {}.write() == "<line />")
		#expect(polygon {}.write() == "<polygon />")
		#expect(polyline {}.write() == "<polyline />")
		#expect(rect {}.write() == "<rect />")

		#expect(a {}.write() == "<a></a>")
		#expect(defs {}.write() == "<defs />")
		#expect(g {}.write() == "<g />")
		#expect(marker {}.write() == "<marker />")
		#expect(mask {}.write() == "<mask />")
		#expect(pattern {}.write() == "<pattern />")
		#expect(`switch` {}.write() == "<switch />")
		#expect(symbol {}.write() == "<symbol />")

		#expect(desc {}.write() == "<desc />")
		#expect(metadata {}.write() == "<metadata />")
		#expect(title {}.write() == "<title></title>")

		#expect(feBlend {}.write() == "<feBlend />")
		#expect(feColorMatrix {}.write() == "<feColorMatrix />")
		#expect(feComponentTransfer {}.write() == "<feComponentTransfer />")
		#expect(feComposite {}.write() == "<feComposite />")
		#expect(feConvolveMatrix {}.write() == "<feConvolveMatrix />")
		#expect(feDiffuseLighting {}.write() == "<feDiffuseLighting />")
		#expect(feDisplacementMap {}.write() == "<feDisplacementMap />")
		#expect(feDropShadow {}.write() == "<feDropShadow />")
		#expect(feFlood {}.write() == "<feFlood />")
		#expect(feFuncA {}.write() == "<feFuncA />")
		#expect(feFuncB {}.write() == "<feFuncB />")
		#expect(feFuncG {}.write() == "<feFuncG />")
		#expect(feFuncR {}.write() == "<feFuncR />")
		#expect(feGaussianBlur {}.write() == "<feGaussianBlur />")
		#expect(feImage {}.write() == "<feImage />")
		#expect(feMerge {}.write() == "<feMerge />")
		#expect(feMergeNode {}.write() == "<feMergeNode />")
		#expect(feMorphology {}.write() == "<feMorphology />")
		#expect(feOffset {}.write() == "<feOffset />")
		#expect(feSpecularLighting {}.write() == "<feSpecularLighting />")
		#expect(feTile {}.write() == "<feTile />")
		#expect(feTurbulence {}.write() == "<feTurbulence />")

		#expect(linearGradient {}.write() == "<linearGradient />")
		#expect(radialGradient {}.write() == "<radialGradient />")
		#expect(stop {}.write() == "<stop />")

		#expect(image {}.write() == "<image />")
		#expect(path {}.write() == "<path />")
		#expect(text {}.write() == "<text />")
		#expect(use {}.write() == "<use />")

		#expect(feDistantLight {}.write() == "<feDistantLight />")
		#expect(fePointLight {}.write() == "<fePointLight />")
		#expect(feSpotLight {}.write() == "<feSpotLight />")

		#expect(textPath {}.write() == "<textPath />")
		#expect(tspan {}.write() == "<tspan />")

		#expect(clipPath {}.write() == "<clipPath />")
		#expect(filter {}.write() == "<filter />")
		#expect(foreignObject {}.write() == "<foreignObject />")
		#expect(view {}.write() == "<view />")
	}
}
