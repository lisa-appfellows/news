//
//  FixtureClient.swift
//  News
//
//  Created by Lisa Fellows on 2026-12-16.
//

import Foundation
import NewsKit

final class FixtureClient: NewsAPIClient {
    private let library: [NewsArticle]

    init(library: [NewsArticle]? = nil) {
        self.library = library ??
        FixtureLibrary.makeArticles(in: 1...NewsLimit.FreeTier.totalResults)
    }

    func fetch(_ query: NewsQuery, page: Int) async throws -> NewsPage {
        guard !library.isEmpty else {
            throw NewsAPIError.failedToFetch("Fixture library is empty")
        }

        let total = library.count
        let pageSize = try pageSize(from: query.pathParams)

        guard let range = articleRange(
            page: page,
            pageSize: pageSize,
            total: total
        ) else {
            return NewsPage(totalResults: total, articles: [], page: page)
        }

        let articles = Array(library[range])
        return NewsPage(totalResults: total, articles: articles, page: page)
    }

    private func pageSize(from params: [NewsParam]) throws -> Int {
        guard let param = params.first(where: { $0.name == .pageSize }),
              let pageSize = Int(param.value)
        else {
            throw NewsAPIError.invalidRequest("Page size is missing from params")
        }
        return pageSize
    }

    private func articleRange(page: Int, pageSize: Int, total: Int) -> Range<Int>? {
        let offset = pageSize * (page - 1)
        guard offset < total else { return nil }
        let end = min(offset + pageSize, total)
        return offset..<end
    }
}
