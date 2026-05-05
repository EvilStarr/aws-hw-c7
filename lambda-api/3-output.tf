output "python_sample_url" {
  value = "${aws_api_gateway_stage.prod.invoke_url}/python?name=Pyjdollas"
}
output "node_sample_url" {
  value = "${aws_api_gateway_stage.prod.invoke_url}/node?name=Nodemj"
}

output "api_url" {
  value = aws_api_gateway_stage.prod.invoke_url
}
