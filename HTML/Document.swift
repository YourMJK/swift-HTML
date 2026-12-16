//
//  Document.swift
//  swift-HTML
//
//  Created by YourMJK on 2026-12-15.
//

import OrderedCollections

extension HTML {
	public struct Document {
		public let root = HTML.html()
		
		public init(attributes: Attributes = [:], content: [Content] = []) {
			self.root.attributes = attributes
			self.root.content = content
		}
		
		public func serialize() -> String {
			var result = "<!DOCTYPE html>"
			func newline() { result.append("\n") }
			
			if root.indent { newline() }
			root.serialize(into: &result)
			if root.indent { newline() }
			
			return result
		}
	}
}
