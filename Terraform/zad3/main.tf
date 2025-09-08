variable "zmienna" {
description = "jakas zmienna"
type = string
#default = "tekst"
}

resource "local_file" "user_file" {
  filename = "${path.module}/plik.txt"
  content = "Zmienna to ${var.zmienna}"
}
