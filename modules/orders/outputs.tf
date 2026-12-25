output "queue_url" {
  description = "URL of the orders queue."
  value       = aws_sqs_queue.orders.url
}

output "receipts_bucket" {
  description = "Bucket the receipts are written to."
  value       = aws_s3_bucket.receipts.id
}
