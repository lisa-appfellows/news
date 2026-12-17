//
//  FixtureLibrary.swift
//  News
//
//  Created by Lisa Fellows on 2026-12-16.
//

import Foundation
import NewsKit

enum FixtureLibrary {
    static var previewArticle: NewsArticle { makeArticle(index: 1) }

    static func makeArticles(in range: ClosedRange<Int>) -> [NewsArticle] {
        Array(range).map { index in
            let publishedAt = Date().ISO8601Format()
            return makeArticle(index: index, publishedAt: publishedAt)
        }
    }

    static func makeArticle(
        index: Int,
        publishedAt: String = Date().ISO8601Format()
    ) -> NewsArticle {
        NewsArticle(
            sourceName: "Source",
            author: "Author Name",
            title: "Title \(index)",
            description: "Description",
            url: "https://example.com/\(index)",
            publishedAt: publishedAt
        )
    }
}
