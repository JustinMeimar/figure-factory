#let to-cm(v) = if type(v) == length { v / 1cm } else { v }

#let resolve-role(style, role-name) = {
  if type(role-name) == dictionary { role-name }
  else { style.roles.at(role-name) }
}

#let resolve-font(style, role) = {
  style.fonts.at(role.font-key)
}

#let styled-text(style, role-name, body) = {
  let role = resolve-role(style, role-name)
  let font = resolve-font(style, role)
  text(font: font, size: role.text-size, weight: role.text-weight, body)
}

#let merge-style(base, overrides) = {
  let result = base
  for key in overrides.keys() {
    let val = overrides.at(key)
    if key in result and type(result.at(key)) == dictionary and type(val) == dictionary {
      result.insert(key, merge-style(result.at(key), val))
    } else {
      result.insert(key, val)
    }
  }
  result
}
