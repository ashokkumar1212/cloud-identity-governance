variable "alert_email" {
  type        = string
  default     = "Ashokkumar.sangeetham@gmail.com"
  description = "Target notification address for cloud budget threshold breaches"
}

variable "monthly_limit_usd" {
  type        = number
  default     = 10
  description = "Hard budget limit in USD"
}
