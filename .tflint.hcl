plugin "terraform" {
  enabled = true
  preset  = "recommended"

  disabled_by_default = false
}

rule "terraform_unused_declarations" {
  enabled = false
}