//
//  Node.swift
//  swift-HTML
//
//  Created by YourMJK on 21.05.26.
//

import OrderedCollections

extension HTML {
	public typealias Attributes = OrderedDictionary<String, String?>
	
	public class Node {
		public let tag: String
		public var attributes: Attributes
		public var content: [Content]
		let selfClosing: Bool
		var indent: Bool = false
		
		public init(tag: String, attributes: Attributes = [:], content: [Content] = [], selfClosing: Bool = false) {
			self.tag = tag
			self.attributes = attributes
			self.content = content
			self.selfClosing = selfClosing
		}
	}
}
