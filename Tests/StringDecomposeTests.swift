//
//  StringDecomposeTests.swift
//  HandyText
//
//  Created by Yakiv Serhiienko on 08.07.2026.
//

import Testing
@testable import HandyText

@Test("String Decompose Tests")
func testStringDecompose() {
  let components1 = "1 <a><b>2</b></a>".decompose()

  #expect(components1.count == 2)
  #expect(components1[0] == (nil, "1 "))
  #expect(components1[1] == ("a", "<b>2</b>"))

  let components2 = "1 <a><b>2</b>".decompose()

  #expect(components2.count == 4)
  #expect(components2[0] == (nil, "1 "))
  #expect(components2[1] == (nil, "<"))
  #expect(components2[2] == (nil, "a>"))
  #expect(components2[3] == ("b", "2"))

  let components3 = "1 < 2".decompose()

  #expect(components3.count == 2)
  #expect(components3[0] == (nil, "1 "))
  #expect(components3[1] == (nil, "< 2"))

  let components4 = "visit our <u>site</u> to learn more".decompose()

  #expect(components4.count == 3)
  #expect(components4[0] == (nil, "visit our "))
  #expect(components4[1] == ("u", "site"))
  #expect(components4[2] == (nil, " to learn more"))
}
