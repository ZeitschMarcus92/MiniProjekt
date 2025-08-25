variable "rg_name" {
  type    = string
  default = "Kurs2"   # <- exakt so, ohne Bindestrich
}

variable "kuerzel" {
  type = string
  
}

variable "api_token_value" {
  type      = string
  sensitive = true
  default   = "DUMMY-12345"  
}
