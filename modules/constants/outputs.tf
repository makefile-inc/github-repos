locals {
  label_colors = {
    LABEL_COLOR_RED         = "d73a4a" # bugs, critical
    LABEL_COLOR_DARK_RED    = "b60205" # blockers, security
    LABEL_COLOR_ORANGE      = "d93f0b" # high priority, breaking changes
    LABEL_COLOR_YELLOW      = "fbca04" # warnings, skip tests
    LABEL_COLOR_GREEN       = "0e8a16" # new features, ready to merge
    LABEL_COLOR_LIGHT_GREEN = "a2eeef" # enhancement
    LABEL_COLOR_BLUE        = "0075ca" # documentation, tasks 
    LABEL_COLOR_DARK_BLUE   = "1d76db" # refactoring, infra
    LABEL_COLOR_PURPLE      = "7057ff" # release, deps
    LABEL_COLOR_PINK        = "d876e3" # questions
    LABEL_COLOR_GRAY        = "cfd3d7" # duplicates, wontfix, invalid
  }
}

output "label_colors" {
  description = "Map of standard GitHub label hex colors (without #)"
  value       = local.label_colors
}

output "label_colors" {
  description = "Map of standard GitHub label hex colors (without #)"
  value       = local.label_colors
}

output "LABEL_COLOR_RED" {
  description = "Red color (d73a4a)"
  value       = local.label_colors.LABEL_COLOR_RED
}

output "LABEL_COLOR_DARK_RED" {
  description = "Dark red color (b60205)"
  value       = local.label_colors.LABEL_COLOR_DARK_RED
}

output "LABEL_COLOR_ORANGE" {
  description = "Orange color (d93f0b)"
  value       = local.label_colors.LABEL_COLOR_ORANGE
}

output "LABEL_COLOR_YELLOW" {
  description = "Yellow color (fbca04)"
  value       = local.label_colors.LABEL_COLOR_YELLOW
}

output "LABEL_COLOR_GREEN" {
  description = "Green color (0e8a16)"
  value       = local.label_colors.LABEL_COLOR_GREEN
}

output "LABEL_COLOR_LIGHT_GREEN" {
  description = "Light green / cyan color (a2eeef)"
  value       = local.label_colors.LABEL_COLOR_LIGHT_GREEN
}

output "LABEL_COLOR_BLUE" {
  description = "Blue color (0075ca)"
  value       = local.label_colors.LABEL_COLOR_BLUE
}

output "LABEL_COLOR_DARK_BLUE" {
  description = "Dark blue color (1d76db)"
  value       = local.label_colors.LABEL_COLOR_DARK_BLUE
}

output "LABEL_COLOR_PURPLE" {
  description = "Purple color (7057ff)"
  value       = local.label_colors.LABEL_COLOR_PURPLE
}

output "LABEL_COLOR_PINK" {
  description = "Pink color (d876e3)"
  value       = local.label_colors.LABEL_COLOR_PINK
}

output "LABEL_COLOR_GRAY" {
  description = "Gray color (cfd3d7)"
  value       = local.label_colors.LABEL_COLOR_GRAY
}
