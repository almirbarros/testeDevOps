variable "location"{
    type    = string
    default = "brazilsouth"
}

variable "tags" {
  type        = map
  description = "Tags para os recursos"
  default     = {
        "Ambiente"    = "Desenvolvimento"
        "Integracao"  = "Processo Devops"
        "Compania"    = "Aula de Devops"
        "Area"        = "Marketing"

  }
}