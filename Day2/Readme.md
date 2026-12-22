# Day 2 — Private S3, KMS, and WAF

This folder demonstrates AWS storage encryption and request filtering with
Terraform; Cloudflare and CloudFront below describe an intended, unconfigured design.

## Current configuration

- AWS provider region: `eu-central-1`; an unused `us-east-1` provider is declared.
- S3 bucket: `nti-terraform-day-2-hamada` by default; changeable with `s3_bucket`.
- S3 object key: `Hamada/index.html`.
- Bucket default encryption: SSE-KMS with S3 Bucket Key enabled.
- Public access: all four S3 Block Public Access settings are enabled.
- KMS key: `alias/Hamada_key`, automatic rotation enabled, nine-day deletion window.
- WAF: regional Web ACL, default allow, AWS Common Rule Set, metrics and sampling.

**Before planning:** `S3.tf` refers to `index.html`, but this folder has
`index_day2.html`. Resolve the mismatch before running Terraform.

CloudFront, OAC, ACM, Cloudflare DNS, tenant routing, signed access, and
CloudFront Functions are not configured here. The WAF is `REGIONAL`; CloudFront
requires `CLOUDFRONT` scope. Confirm ownership with the trainer before changes.

## Intended request path

```text
Visitor --HTTPS--> Cloudflare proxy --HTTPS--> CloudFront --OAC--> Private S3
```

- Cloudflare provides DNS and, when proxied, receives visitor traffic first.
- CloudFront is the CDN distribution; S3 is its origin and stores the objects.
- OAC signs CloudFront's requests to S3 so the bucket can remain private.
- S3 prefixes such as `Hamada/` organize tenant files; prefixes alone do not
  enforce tenant security.
- Confirm hostnames/access rules with the trainer. CloudFront ACM certificates
  are typically in `us-east-1`.

## Key concepts and checks

1. **DNS:** A records point to IPv4 addresses; CNAME records point to hostnames.
   Proxied Cloudflare records send web traffic through Cloudflare; DNS-only
   records only resolve names. Point the application hostname at CloudFront only
   after its alternate domain name and certificate are ready.
2. **TLS:** Full (strict) uses HTTPS to the origin and validates its certificate
   and hostname. Check certificate names/status for both hostnames.
3. **S3 and CloudFront:** Test that a direct S3 object request is denied and the
   same object is served through CloudFront. Check `/shop/`, `/blog/`, and an
   unmatched path against the configured behavior (if any).
4. **KMS:** Inspect bucket/object encryption and the key policy. Record who can
   administer, encrypt, and decrypt. A reader without KMS decrypt permission
   cannot read an SSE-KMS object. If CloudFront serves these objects, its
   identity may also need KMS decrypt permission.
5. **Key lifecycle:** Verify automatic rotation in the AWS Console. Terraform
   destroy schedules key deletion; this key's pending window is nine days.
   Do not schedule deletion as a test: objects encrypted under a deleted key
   may become unreadable.
6. **WAF:** Check the Web ACL scope, region, association, matching rule, action,
   metrics, and logs. Blocking Cloudflare source IPs can block proxied visitors.
7. **Functions and development access:** Test root and directory paths, and
   development access with and without credentials. A password in browser
   JavaScript is public, not secure authentication. Verify production
   separately.
8. **Signed content:** If configured, compare requests without a signature,
   with valid and expired signatures. Signed URLs/cookies restrict content,
   not an entire site's user authentication.
9. **Caching:** Cloudflare and CloudFront cache independently. Record response
   headers, update a test asset, identify the stale cache, purge/invalidate that
   layer, and retest.

## Practical record

For each check, record: **question → source → answer in my own words →
configuration inspected → test result → what I can explain now**.

| Check | Result/evidence |
| --- | --- |
| Trainer, zone owner, development and production hostnames | |
| DNS target and proxy status | |
| HTTPS certificates and test results | |
| Direct S3 denied / CloudFront object delivered | |
| Tenant paths and default behavior | |
| KMS policy, rotation, and CloudFront access | |
| WAF association, allowed/restricted request, logs | |
| Development access and production behavior | |
| Signed access and cache purge results | |

## Official documentation

- [CloudFront OAC and private S3](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-s3.html)
- [CloudFront TLS and ACM](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/cnames-and-https-requirements.html)
- [CloudFront signed content](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/PrivateContent.html)
- [AWS WAF](https://docs.aws.amazon.com/waf/latest/developerguide/web-acl.html)
- [S3 SSE-KMS](https://docs.aws.amazon.com/AmazonS3/latest/userguide/UsingKMSEncryption.html)
- [KMS key rotation](https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html) · [KMS deletion](https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html)
- [Cloudflare DNS and proxy](https://developers.cloudflare.com/dns/proxy-status/) · [TLS modes](https://developers.cloudflare.com/ssl/origin-configuration/ssl-modes/) · [Cache purge](https://developers.cloudflare.com/cache/how-to/purge-cache/)

## Terraform

From `Day2/`, run `terraform init`, `terraform validate`, and `terraform plan`.
Review the plan, AWS account, region, and cost before applying. State files can
contain sensitive details; keep them private.
