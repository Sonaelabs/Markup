//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

public import Markup

/// The XML declaration, `<?xml version="1.0" encoding="UTF-8"?>`.
public typealias xml = Sitemap.Declaration<Sitemap.XML>

public typealias urlset<Content: Sitemap.Node> = Sitemap.Element<Sitemap.Urlset, Content>
public typealias url<Content: Sitemap.Node> = Sitemap.Element<Sitemap.Url, Content>

/// The full address of a page. Only accepts text, which is escaped.
public typealias loc = Sitemap.Element<Sitemap.Loc, Text>
