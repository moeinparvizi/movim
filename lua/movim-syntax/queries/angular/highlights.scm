; extends

([
  (ternary_operator)
  (conditional_operator)
  (coalescing_operator)
  "?."
 ] @operator.question
 (#set! priority 110))

((tag_name) @tag.component
  (#lua-match? @tag.component "^[%a][%w]*%-")
  (#set! priority 110))

([
  (start_tag
    (tag_name) @_component
    (attribute
      [
        (attribute_name) @tag.attribute.component
        (property_binding (binding_name) @tag.attribute.component)
        (event_binding (binding_name) @tag.attribute.component)
        (two_way_binding (binding_name) @tag.attribute.component)
        (structural_directive (identifier) @tag.attribute.component)
      ]))
  (self_closing_tag
    (tag_name) @_component
    (attribute
      [
        (attribute_name) @tag.attribute.component
        (property_binding (binding_name) @tag.attribute.component)
        (event_binding (binding_name) @tag.attribute.component)
        (two_way_binding (binding_name) @tag.attribute.component)
        (structural_directive (identifier) @tag.attribute.component)
      ]))
 ]
 (#lua-match? @_component "^[%a][%w]*%-")
 (#set! priority 110))
