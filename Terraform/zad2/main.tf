terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

resource "local_file" "katalog" {
  filename = "${path.module}/folder/plit.txt"
  content  = "To plik w katalogu"
}
