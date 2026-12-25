import json
import os

import boto3

s3 = boto3.client("s3")


def handler(event, context):
    failed = []

    for record in event["Records"]:
        try:
            order = json.loads(record["body"])
            s3.put_object(
                Bucket=os.environ["RECEIPTS_BUCKET"],
                Key=f"{order['id']}.txt",
                Body=f"Order {order['id']}: {order['total']} EUR",
            )
        except Exception as error:
            print(f"Order failed: {error!r}")
            failed.append({"itemIdentifier": record["messageId"]})

    return {"batchItemFailures": failed}
