//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension HTMX {

	/// A type representing the HTTP method of a request.
	public enum Method: String, Sendable {

		/// Issues a `GET` request.
		case get

		/// Issues a `POST` request.
		case post

		/// Issues a `PUT` request.
		case put

		/// Issues a `PATCH` request.
		case patch

		/// Issues a `DELETE` request.
		case delete

		/// Issues a `QUERY` request.
		case query
	}
}
