# Copyright 2026
# license that can be found in the LICENSE file.

variable "settings" {
  type = object({
    # repo name
    name        = string 
    # mark repo as public or private               
    is_public   = optional(bool, true)
    # repo description
    description = string
    # list of topics                
    topics      = optional(set(string))
    # gitignore template (for get: gh repo gitignore list)
    gitignore   = optional(string)
    # license for repo (for get: gh repo license list)
    license     = optional(string, "unlicense") 
    # Set ACTIONS_STEP_DEBUG variable to 'true'
    enable_debug_actions = optional(bool, false)
    # Variables to add to repository
    variables            = optional(map(string), {})
    # Secrets to add to repository
    # If use in makefile-inc/github-repos please not pass directly
    # Use ./organizations/ORG/repos.secrets.tf => local.secrets var
    secrets              = optional(map(string), {})

    # additional tags patters that restricted update and delete
    # by default all v.* tags restricted
    # all restriction available for public repositories or var.have_paid_plan == true
    # pattern docs:
    #   https://ruby-doc.org/core-2.5.1/File.html#method-c-fnmatch
    #   https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#using-fnmatch-syntax
    immutable_tags = optional(set(string), [])

    # additional branch patterns that restricted no fast forward and delete
    # by default, default branch restricted
    # all restriction available for public repositories or var.have_paid_plan == true
    # pattern docs:
    #   https://ruby-doc.org/core-2.5.1/File.html#method-c-fnmatch
    #   https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#using-fnmatch-syntax
    keep_branches = optional(set(string), [])

    # Issue and PR labels
    labels = optional(set(object({
      name        = string
      description = optional(string, "")
      color       = string
    })), [])


    # Protect push to repo in all branches
    # Pass not null if need enable protection
    # and list of user can always bypass protection
    # available for public repositories or var.have_paid_plan == true
    # NOT AVAILABLE NOW. See https://github.com/orgs/community/discussions/184348
    # push_protect = optional(object({
    #   # protect push .github/workflows/ directory
    #   # this set contains github users name (not ids) for bypass protection
    #   # can contains ~MAINTAINERS string that allow bypass for maintainers
    #   # if pass 'all' attribute, workflows protection will skip 
    #   workflows = optional(set(string), [])
    #   # protect push ALL files
    #   # this set contains github users name (not ids) for bypass protection
    #   # can contains ~MAINTAINERS string that allow bypass for maintainers
    #   # if pass this attribute, workflows protection will skip 
    #   all = optional(set(string), [])
    # }))
  })

  validation {
    condition     = length(var.settings.labels) == length(distinct([for l in var.settings.labels : l.name]))
    error_message = "Label names in settings.labels must be unique."
  }

  validation {
    condition     = alltrue([for l in var.settings.labels : can(regex("^#?[0-9a-fA-F]{6}$", l.color))])
    error_message = "Label color must be a valid 6-character hex code (e.g., \"d73a4a\" or \"#d73a4a\")."
  }

  description = "Settings objects to repo"
}

variable "have_paid_plan" {
  type        = bool
  description = "Apply paid features (like rulesets) for private repos"
  default     = false
}
