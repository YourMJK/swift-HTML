//
//  HTMLTests.swift
//  swift-HTML
//
//  Created by YourMJK on 2026-12-16.
//

import Testing
@testable import HTML


@Test func exampleSerialization() {
	let body = HTML.body().indent().content {
		HTML.a().href("https://example.org").content {
			"Example"
		}
	}
	
	body.content {
		HTML.p().content {[
			"Hello",
			HTML.br(),
			"World & Universe!"
		]}
	}
	
	let document = HTML.Document().indent().content {
		body
	}
	
	#expect(document.serialize() ==
		"""
		<!DOCTYPE html>
		<html>
			<body>
				<a href="https://example.org">Example</a>
				<p>Hello<br>World &amp; Universe!</p>
			</body>
		</html>
		
		"""
	)
}


@Test func customTagAndAttribute() {
	let tag = HTML.Node(tag: "tag", attributes: [
		"key": "value"
	], selfClosing: true)
	tag.attribute(key: "second", value: "2")
	tag.attribute(key: "novalue", value: nil)
	
	#expect(tag.serialize() == #"<tag key="value" second="2" novalue>"#)
}


@Test func escaping() {
	let content = #"& < > " '"#
	
	let escaped = HTML.p().id("a&b").content {
		content
	}
	#expect(escaped.serialize() == #"<p id="a&amp;b">&amp; &lt; &gt; &quot; &#39;</p>"#)
	
	let unescaped = HTML.Node(tag: "raw").content {
		HTML.RawText(content)
	}
	#expect(unescaped.serialize() == #"<raw>& < > " '</raw>"#)
}
