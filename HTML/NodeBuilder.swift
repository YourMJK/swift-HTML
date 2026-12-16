//
//  NodeBuilder.swift
//  swift-HTML
//
//  Created by YourMJK on 2026-12-16.
//

extension HTML {
	public protocol NodeBuilder {
		@discardableResult func content(_ element: () -> Content) -> Self
		@discardableResult func content(_ elements: () -> [Content]) -> Self
		@discardableResult func attribute(key: String, value: String?) -> Self
		@discardableResult func attributes(_ elements: () -> Attributes) -> Self
		@discardableResult func indent(_ value: Bool) -> Self
	}
}


extension HTML.NodeBuilder {
	@discardableResult public func id(_ value: String) -> Self { return attribute(key: "id", value: value) }
	@discardableResult public func `class`(_ value: String) -> Self { return attribute(key: "class", value: value) }
	@discardableResult public func src(_ value: String) -> Self { return attribute(key: "src", value: value) }
	@discardableResult public func href(_ value: String) -> Self { return attribute(key: "href", value: value) }
}


extension HTML.Node: HTML.NodeBuilder {
	@discardableResult public func content(_ element: () -> HTML.Content) -> Self {
		content.append(element())
		return self
	}
	
	@discardableResult public func content(_ elements: () -> [HTML.Content]) -> Self {
		content.append(contentsOf: elements())
		return self
	}
	
	@discardableResult public func attribute(key: String, value: String?) -> Self {
		attributes[key] = value
		return self
	}
	
	@discardableResult public func attributes(_ elements: () -> HTML.Attributes) -> Self {
		elements().forEach { (key, value) in
			attributes[key] = value
		}
		return self
	}
	
	@discardableResult public func indent(_ value: Bool = true) -> Self {
		indent = value
		return self
	}
}


extension HTML.Document: HTML.NodeBuilder {
	@discardableResult public func content(_ element: () -> HTML.Content) -> Self {
		root.content(element)
		return self
	}
	
	@discardableResult public func content(_ elements: () -> [HTML.Content]) -> Self {
		root.content(elements)
		return self
	}
	
	@discardableResult public func attribute(key: String, value: String?) -> Self {
		root.attribute(key: key, value: value)
		return self
	}
	
	@discardableResult public func attributes(_ elements: () -> HTML.Attributes) -> Self {
		root.attributes(elements)
		return self
	}
	
	@discardableResult public func indent(_ value: Bool = true) -> Self {
		root.indent(value)
		return self
	}
}
