variable "sky1" {
  type = object({
    rg = map(string)
  })
}

variable "sky_storage" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}