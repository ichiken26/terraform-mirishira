output "message" {
  description = "terraform_data に保存されたメッセージ"
  value       = terraform_data.hello.output
}
