//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import HTML

extension HTMX {

	/// A type representing a request setting that an `hx-config` attribute changes for a single element.
	public struct ConfigOption: RawRepresentable, Sendable {

		/// A type representing when to send credentials, e.g. cookies.
		public enum Credentials: String, Sendable {

			/// Never sends credentials, and ignores those in the response.
			case omit

			/// Sends credentials to the same origin only.
			case sameOrigin = "same-origin"

			/// Always sends credentials, even to another origin.
			case include
		}

		/// A type representing how a request uses the HTTP cache of the browser.
		public enum Cache: String, Sendable {

			/// Uses a fresh cached response, and revalidates a stale one.
			case `default`

			/// Ignores the cache, and doesn't store the response.
			case noStore = "no-store"

			/// Ignores the cache, but stores the response.
			case reload

			/// Always revalidates a cached response before using it.
			case noCache = "no-cache"

			/// Uses a cached response even if it is stale, and only sends a request if there is none.
			case forceCache = "force-cache"

			/// Uses a cached response even if it is stale, and fails if there is none.
			case onlyIfCached = "only-if-cached"
		}

		/// A type representing how to handle a redirect.
		public enum Redirect: String, Sendable {

			/// Follows the redirect.
			case follow

			/// Fails the request.
			case error

			/// Doesn't follow the redirect.
			case manual
		}

		public var rawValue: String

		/// Creates an instance using a string.
		@inlinable public init(rawValue: String) {
			self.rawValue = rawValue
		}

		@usableFromInline init(_ name: String, _ value: String) {
			rawValue = .option(name, value)
		}
	}
}

// MARK: -

extension HTMX.ConfigOption {

	/// Specifies how long to wait for the response before the request is aborted. Zero turns the timeout off.
	@inlinable public static func timeout(_ duration: Duration) -> Self {
		.init("timeout", duration.cssTime)
	}

	/// Specifies when to send credentials, e.g. cookies.
	@inlinable public static func credentials(_ credentials: Credentials) -> Self {
		.init("credentials", credentials.rawValue)
	}

	/// Specifies how the request uses the HTTP cache of the browser.
	@inlinable public static func cache(_ cache: Cache) -> Self {
		.init("cache", cache.rawValue)
	}

	/// Specifies how to handle a redirect.
	@inlinable public static func redirect(_ redirect: Redirect) -> Self {
		.init("redirect", redirect.rawValue)
	}

	/// Specifies the URL to send as the referrer. An empty string sends none.
	@inlinable public static func referrer(_ url: String) -> Self {
		.init("referrer", url)
	}

	/// Specifies the hash that the response must match, e.g. `sha384-…`.
	@inlinable public static func integrity(_ hash: String) -> Self {
		.init("integrity", hash)
	}

	/// Specifies whether to validate the form before the request, overriding `hx-validate`.
	@inlinable public static func validate(_ enable: Bool) -> Self {
		.init("validate", .init(enable))
	}
}
