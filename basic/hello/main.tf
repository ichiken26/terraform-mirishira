# terraform_data はTerraform本体に組み込まれたリソース
# クラウドに何も作らないので、課金を気にせずplan/applyの練習できます！
resource "terraform_data" "hello" {
  input = "Hello Terraform"
}

output "message" {
  value = terraform_data.hello.output
}
