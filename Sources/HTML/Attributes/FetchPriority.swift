//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTML {

	/// Specifies the priority of a resource, relative to other resources of the same kind.
	public enum FetchPriority: String, Sendable {

		/// Fetches the resource with a higher priority.
		case high

		/// Fetches the resource with a lower priority.
		case low

		/// Leaves the decision to the browser.
		case auto
	}
}
