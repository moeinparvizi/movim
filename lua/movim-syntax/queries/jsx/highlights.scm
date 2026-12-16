; extends

([
  (jsx_opening_element name: (identifier) @tag.component.jsx)
  (jsx_closing_element name: (identifier) @tag.component.jsx)
  (jsx_self_closing_element name: (identifier) @tag.component.jsx)
 ]
 (#lua-match? @tag.component.jsx "^%u")
 (#set! priority 130))

([
  (jsx_opening_element name: (member_expression) @tag.component.jsx)
  (jsx_closing_element name: (member_expression) @tag.component.jsx)
  (jsx_self_closing_element name: (member_expression) @tag.component.jsx)
 ]
 (#set! priority 130))

((jsx_attribute (property_identifier) @tag.attribute.jsx)
 (#set! priority 130))

((jsx_attribute
  (property_identifier) @_attribute
  (jsx_expression
    (object (pair key: [(property_identifier) (string)] @property.jsx.style))))
 (#eq? @_attribute "style")
 (#set! priority 130))
