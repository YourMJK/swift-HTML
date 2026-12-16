//
//  HTML.swift
//  swift-HTML
//
//  Created by YourMJK on 21.05.26.
//

public enum HTML {
	public static func html() -> Node { Node(tag: "html") }
	public static func head() -> Node { Node(tag: "head") }
	public static func body() -> Node { Node(tag: "body") }
	public static func meta() -> Node { Node(tag: "meta", selfClosing: true) }  // void
	public static func link() -> Node { Node(tag: "link", selfClosing: true) }  // void
	public static func title() -> Node { Node(tag: "title") }
	public static func header() -> Node { Node(tag: "header") }
	public static func footer() -> Node { Node(tag: "footer") }
	public static func main() -> Node { Node(tag: "main") }
	public static func article() -> Node { Node(tag: "article") }
	public static func section() -> Node { Node(tag: "section") }
	public static func table() -> Node { Node(tag: "table") }
	public static func thead() -> Node { Node(tag: "thead") }
	public static func tbody() -> Node { Node(tag: "tbody") }
	public static func tfoot() -> Node { Node(tag: "tfoot") }
	public static func tr() -> Node { Node(tag: "tr", selfClosing: true) }  // optional end
	public static func th() -> Node { Node(tag: "th", selfClosing: true) }  // optional end
	public static func td() -> Node { Node(tag: "td", selfClosing: true) }  // optional end
	public static func br() -> Node { Node(tag: "br", selfClosing: true) }  // void
	public static func hr() -> Node { Node(tag: "hr", selfClosing: true) }  // void
	public static func p() -> Node { Node(tag: "p") }
	public static func b() -> Node { Node(tag: "b") }
	public static func i() -> Node { Node(tag: "i") }
	public static func a() -> Node { Node(tag: "a") }
	public static func svg() -> Node { Node(tag: "svg") }
	public static func img() -> Node { Node(tag: "img", selfClosing: true) }  // void
	public static func input() -> Node { Node(tag: "input", selfClosing: true) }  // void
	public static func div() -> Node { Node(tag: "div") }
	public static func span() -> Node { Node(tag: "span") }
	public static func code() -> Node { Node(tag: "code") }
	public static func pre() -> Node { Node(tag: "pre") }
	public static func ol() -> Node { Node(tag: "ol") }
	public static func ul() -> Node { Node(tag: "ul") }
	public static func li() -> Node { Node(tag: "li") }
	public static func details() -> Node { Node(tag: "details") }
	public static func summary() -> Node { Node(tag: "summary") }
	public static func h(_ n: UInt) -> Node { Node(tag: "h\(n)") }
	
	public static func abbr() -> Node { Node(tag: "abbr") }
	public static func address() -> Node { Node(tag: "address") }
	public static func area() -> Node { Node(tag: "area", selfClosing: true) }  // void
	public static func aside() -> Node { Node(tag: "aside") }
	public static func audio() -> Node { Node(tag: "audio") }
	public static func base() -> Node { Node(tag: "base", selfClosing: true) }  // void
	public static func bdi() -> Node { Node(tag: "bdi") }
	public static func bdo() -> Node { Node(tag: "bdo") }
	public static func blockquote() -> Node { Node(tag: "blockquote") }
	public static func button() -> Node { Node(tag: "button") }
	public static func canvas() -> Node { Node(tag: "canvas") }
	public static func caption() -> Node { Node(tag: "caption") }
	public static func cite() -> Node { Node(tag: "cite") }
	public static func col() -> Node { Node(tag: "col", selfClosing: true) }  // void
	public static func colgroup() -> Node { Node(tag: "colgroup") }
	public static func data() -> Node { Node(tag: "data") }
	public static func datalist() -> Node { Node(tag: "datalist") }
	public static func dd() -> Node { Node(tag: "dd") }
	public static func del() -> Node { Node(tag: "del") }
	public static func dfn() -> Node { Node(tag: "dfn") }
	public static func dialog() -> Node { Node(tag: "dialog") }
	public static func dl() -> Node { Node(tag: "dl") }
	public static func dt() -> Node { Node(tag: "dt") }
	public static func em() -> Node { Node(tag: "em") }
	public static func embed() -> Node { Node(tag: "embed", selfClosing: true) }  // void
	public static func fieldset() -> Node { Node(tag: "fieldset") }
	public static func figcaption() -> Node { Node(tag: "figcaption") }
	public static func figure() -> Node { Node(tag: "figure") }
	public static func form() -> Node { Node(tag: "form") }
	public static func hgroup() -> Node { Node(tag: "hgroup") }
	public static func iframe() -> Node { Node(tag: "iframe") }
	public static func ins() -> Node { Node(tag: "ins") }
	public static func kbd() -> Node { Node(tag: "kbd") }
	public static func label() -> Node { Node(tag: "label") }
	public static func legend() -> Node { Node(tag: "legend") }
	public static func map() -> Node { Node(tag: "map") }
	public static func mark() -> Node { Node(tag: "mark") }
	public static func menu() -> Node { Node(tag: "menu") }
	public static func meter() -> Node { Node(tag: "meter") }
	public static func nav() -> Node { Node(tag: "nav") }
	public static func noscript() -> Node { Node(tag: "noscript") }
	public static func object() -> Node { Node(tag: "object") }
	public static func optgroup() -> Node { Node(tag: "optgroup") }
	public static func option() -> Node { Node(tag: "option") }
	public static func output() -> Node { Node(tag: "output") }
	public static func param() -> Node { Node(tag: "param") }
	public static func picture() -> Node { Node(tag: "picture") }
	public static func progress() -> Node { Node(tag: "progress") }
	public static func q() -> Node { Node(tag: "q") }
	public static func rp() -> Node { Node(tag: "rp") }
	public static func rt() -> Node { Node(tag: "rt") }
	public static func ruby() -> Node { Node(tag: "ruby") }
	public static func s() -> Node { Node(tag: "s") }
	public static func samp() -> Node { Node(tag: "samp") }
	public static func script() -> Node { Node(tag: "script") }
	public static func search() -> Node { Node(tag: "search") }
	public static func select() -> Node { Node(tag: "select") }
	public static func small() -> Node { Node(tag: "small") }
	public static func source() -> Node { Node(tag: "source", selfClosing: true) }  // void
	public static func strong() -> Node { Node(tag: "strong") }
	public static func style() -> Node { Node(tag: "style") }
	public static func sub() -> Node { Node(tag: "sub") }
	public static func sup() -> Node { Node(tag: "sup") }
	public static func template() -> Node { Node(tag: "template") }
	public static func textarea() -> Node { Node(tag: "textarea") }
	public static func time() -> Node { Node(tag: "time") }
	public static func track() -> Node { Node(tag: "track", selfClosing: true) }  // void
	public static func u() -> Node { Node(tag: "u") }
	public static func `var`() -> Node { Node(tag: "var") }
	public static func video() -> Node { Node(tag: "video") }
	public static func wbr() -> Node { Node(tag: "wbr", selfClosing: true) }  // void
}
