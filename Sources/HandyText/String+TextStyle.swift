//
//  String+TextStyle.swift
//  HandyText
//
//  Copyright © 2016 aleksey chernish. All rights reserved.
//

import Foundation

extension String {
  
  public func withStyle(_ style: TextStyle) -> NSAttributedString {
    guard let tagScheme = style.tagScheme else {
      return makeAttributed(with: style)
    }
    
    let result = NSMutableAttributedString()
    
    for (tag, substring) in decompose() {
      if let tag = tag, let substring = substring {
        result.append(substring.withStyle(tagScheme.modifier(for: tag)(style)))
      } else if let substring = substring {
        result.append(substring.makeAttributed(with: style))
      }
    }
    
    return result
  }
  
  func decompose() -> [(tag: String?, text: String?)] {
    guard !isEmpty else { return [] }

    var result: [(tag: String?, text: String?)] = []
    var remaining = self

    while let open = remaining.firstIndex(of: "<") {
      if open > remaining.startIndex {
        result.append((nil, String(remaining[..<open])))
      }

      guard let close = remaining[open...].firstIndex(of: ">") else {
        result.append((nil, String(remaining[open...])))
        return result
      }

      let tag = String(remaining[remaining.index(after: open)..<close])

      guard
        !tag.isEmpty,
        !tag.contains("<"),
        !tag.contains(">"),
        !tag.contains("/")
      else {
        result.append((nil, "<"))
        remaining.removeFirst(open == remaining.startIndex ? 1 : remaining.distance(from: remaining.startIndex, to: open) + 1)
        continue
      }

      let closingTag = "</\(tag)>"

      guard let closingRange = remaining.range(of: closingTag) else {
        result.append((nil, "<"))
        remaining.removeFirst(open == remaining.startIndex ? 1 : remaining.distance(from: remaining.startIndex, to: open) + 1)
        continue
      }

      let body = String(remaining[remaining.index(after: close)..<closingRange.lowerBound])
      result.append((tag, body))

      remaining = String(remaining[closingRange.upperBound...])
    }

    if !remaining.isEmpty {
      result.append((nil, remaining))
    }

    return result
  }

}

private extension String {
  
  func makeAttributed(with style: TextStyle) -> NSAttributedString {
    var string: String
    
    switch style.caseTrait {
    case .capitalized: string = capitalized
    case .lowercase: string = lowercased()
    case .uppercase: string = uppercased()
    case .none: string = self
    }
    
    return NSAttributedString(string: string,
                              attributes: style.textAttributes)
  }

}

