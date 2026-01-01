//
// RDFTests + Mocks.swift
//
// Copyright (c) 2016 - 2025 Nuno Dias
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

@testable import FeedKit

extension RDFTests {
  var mock: RSSFeed {
    .init(
      channel: .init(
        title: "Sample Feed",
        link: "http://www.example.org/",
        description: "For documentation only",
        items: [
          .init(
            title: "First of all",
            link: "http://example.org/archives/2002/09/04.html#first_of_all",
            description: " I didn't want to copy across the original description ",
            guid: .init(
              text: "http://www.example.org/1",
            ),
            dublinCore: .init(
              subject: "Quotes",
              date:FeedDateFormatter(spec: .rfc3339).date(from: "2004-05-30T14:23:54-06:00"),
            ),
            content: .init(
              encoded: "<p>I didn't want to copy across the original description</p>",
            ),
          ),
        ],
        dublinCore: .init(
          creator: "Mark Pilgrim (creator@example.org)",
          date: FeedDateFormatter(spec: .rfc3339).date(from: "2004-06-04T17:40:33-05:00"),
          language: "en",
        ),
      )
    )
  }
}
