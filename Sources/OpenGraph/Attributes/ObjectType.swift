//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension OpenGraph {

	/// A type representing what a page is about. Custom types are written as a string.
	public enum ObjectType: String, Sendable {

		/// A website. The default for pages without a type.
		case website

		/// An article, e.g. a blog post.
		case article

		/// A book.
		case book

		/// A profile of a person.
		case profile

		/// A song.
		case song = "music.song"

		/// A music album.
		case album = "music.album"

		/// A music playlist.
		case playlist = "music.playlist"

		/// A radio station.
		case radioStation = "music.radio_station"

		/// A movie.
		case movie = "video.movie"

		/// An episode of a TV show.
		case episode = "video.episode"

		/// A TV show.
		case tvShow = "video.tv_show"

		/// A video that is none of the other types.
		case video = "video.other"
	}
}
