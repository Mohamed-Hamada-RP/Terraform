# Topic 1 — Architecture and responsibilities

## Request path

```text
Visitor
  └─ Cloudflare DNS/proxy (record defined in Terraform; not applied/verified)
       └─ HTTPS
            └─ CloudFront distribution + WAF (defined in Terraform)
                 └─ OAC-signed request
                      └─ Private S3 bucket (origin)
```

KMS encrypts S3 objects at rest; it is not another hop in the visitor request.
Terraform uploads the portfolio build's `index.html` and assets to S3. The code
does not yet define tenant-specific paths such as `/shop/*` or `/blog/*`.

## Answers from the project

- **Multi-tenant hosting:** one hosting platform serves multiple sites or
  customers. S3 prefixes can organize tenant files, but prefixes alone do not
  isolate access. This project currently has one sample object, not tenant
  routing.
- **Service responsibilities:** Cloudflare is intended to provide DNS and
  proxying; CloudFront is the CDN distribution that applies its behavior and
  cache settings; the S3 bucket is the origin that stores objects. OAC signs
  CloudFront requests to the private bucket. WAF is associated with CloudFront.
- **Origin vs distribution:** the origin stores the original content; the
  distribution is the CloudFront configuration and endpoint that delivers it.
- **Regions:** an AWS Region is a geographic AWS resource location. The S3
  bucket and KMS key use `eu-central-1`. CloudFront is global. CloudFront-scoped
  WAF is configured through `us-east-1`; a custom ACM viewer certificate would
  also need to be requested in `us-east-1`.
- **Hostname:** `app_hostname` defaults to `hamada.omartamer.site`; confirm it
  and the zone owner before apply. Terraform defines ACM DNS validation and a
  CloudFront alias for this hostname, but no live certificate or DNS test has
  been confirmed. Separate development/production names are not specified.
- **Ownership:** the Terraform describes the AWS resources. No architecture
  diagram or trainer ownership instructions were found in this folder, so the
  Cloudflare zone owner, hostname owner, and trainer-managed components must be
  confirmed before changing shared DNS or deploying.

## Practical record

| Item | Finding |
| --- | --- |
| AWS code inspected | `Provider.tf`, `S3.tf`, `KMS.tf`, `cloudfront.tf`, `WAF.tf` |
| Development hostname | Not provided; confirm with trainer |
| Production hostname | Not provided; confirm with trainer |
| Cloudflare zone owner / DNS editor | Not provided; confirm before changes |
| Live AWS deployment and request test | Not checked; no AWS apply or live test performed |

**Explain from memory:** a proxied visitor reaches Cloudflare, then CloudFront.
CloudFront evaluates its WAF and cache behavior, and retrieves a cache miss
from the private S3 origin using OAC. KMS protects the stored object.

## Official sources

- [CloudFront overview: distributions and origins](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/Introduction.html)
- [AWS Regions](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions.html)
- [CloudFront OAC for private S3 origins](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-s3.html)
- [CloudFront certificate and ACM region requirements](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/cnames-and-https-requirements.html)
