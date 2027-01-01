# Markup: A Swift DSL for generating HTML.

### ⚠️ Not intended for general use

This repository is public for convenience, not as a released library.

It exists to serve a small number of my own projects. Versions are tagged, but there is no changelog, and no stability guarantee before 1.0.0. `main` is the only branch, it moves whenever I need something, and breaking changes land there without notice or deprecation.

**Please don't depend on this.** Use [Elementary](https://github.com/sliemeobn/elementary) instead — it's the library that inspired this one, it covers the same ground, and it's properly released and maintained. If you found your way here looking for a Swift HTML DSL, Elementary is almost certainly what you want.

I'm not accepting issues or pull requests, and I won't be responding to feature requests. This isn't unfriendliness — I just don't have the capacity to support external users, and I'd rather say so plainly than leave anyone guessing.

## If you're using it anyway

Stay within one minor version. Never track `main`.

```swift
.package(
    url: "https://github.com/sonaelabs/markup.git",
    .upToNextMinor(from: "0.2.0")
)
```

Before 1.0.0, the version number tells you what to expect:

- Next minor version (0.2.0 → 0.3.0): existing calls may no longer compile, or the same call renders different output. This includes bug fixes that change the output.
- Next patch version (0.2.0 → 0.2.1): everything else, e.g. new attributes, documentation and tests.

## Requirements

- Swift 6.4+

## htmx

The `HTMX` target supports htmx 4 only. Left out on purpose:

- `:inherited` and `:append`: every element states its own attributes.
- `hx-on`, `js:` values and trigger filters such as `click[ctrlKey]`: no inline JavaScript.

## Sitemap

The `Sitemap` target writes a `sitemap.xml` from a list of addresses:

```swift
Sitemap(addresses.map { Sitemap.Page($0) }).content.write()
```

There is no generic XML target on purpose: another XML format gets its own target.

## Acknowledgements

The design of this package is heavily inspired by [Elementary](https://github.com/sliemeobn/elementary) by Simon Leeb. Markup exists only because I wanted to explore some ideas of my own and needed specific things for my projects — not because Elementary was lacking.

## License

[MIT](LICENSE.md) — you're free to use, copy, and modify this.
The license grants you rights; it doesn't come with support.
