//
//  FixtureClientTests.swift
//  NewsTests
//
//  Created by Lisa Fellows on 2026-12-16.
//

import NewsKit
import XCTest
@testable import News

final class FixtureClientTests: XCTestCase {
    func testPagination() async throws {
        let query = TestQuery()
        let library = FixtureLibrary.makeArticles(in: 1...12)
        let client = FixtureClient(library: library)

        let first = try await client.fetch(query, page: 1)
        assertPagination(first, page: 1, totalResults: 12, range: 1...5)

        let second = try await client.fetch(query, page: 2)
        assertPagination(second, page: 2, totalResults: 12, range: 6...10)

        let third = try await client.fetch(query, page: 3)
        assertPagination(third, page: 3, totalResults: 12, range: 11...12)

        let fourth = try await client.fetch(query, page: 4)
        assertPagination(fourth, page: 4, totalResults: 12)
    }

    private func assertPagination(
        _ newsPage: NewsPage,
        page: Int,
        totalResults: Int,
        range: ClosedRange<Int>? = nil
    ) {
        XCTAssertEqual(newsPage.page, page)
        XCTAssertEqual(newsPage.totalResults, totalResults)
        if let range {
            XCTAssertEqual(newsPage.articles.first?.title, title(for: range.lowerBound))
            XCTAssertEqual(newsPage.articles.last?.title, title(for: range.upperBound))
        } else {
            XCTAssertTrue(newsPage.articles.isEmpty)
        }
    }

    private func title(for index: Int) -> String {
        "Title \(index)"
    }
}

private struct TestQuery: NewsQuery {
    let path = NewsPath.topHeadlines
    let pathParams: [NewsParam] = [.q("search"), .pageSize(5)]
}
