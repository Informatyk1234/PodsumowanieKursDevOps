terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

resource "local_file" "hello" {
  filename = "${path.module}/a.txt"
  content  = "To plik a"
}
resource "local_file" "hello2" {
  filename = "${path.module}/b.txt"
  content  = "To plik b"
}