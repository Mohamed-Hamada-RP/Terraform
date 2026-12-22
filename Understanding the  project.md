---
tags:
  - terraform
  - project
  - learning-roadmap
---

# Project questions and practical guide

Use these questions to research the project one topic at a time. Find an explanation in reliable documentation, write it in your own words, then complete the practical task and record what happened.

## 1. Architecture and responsibilities

### Questions to research

- What does multi-tenant hosting mean in this project?
- How does a visitor's request travel through Cloudflare, CloudFront, and the private S3 bucket?
- What is an AWS region, and which resources need to be in `us-east-1`?
- What is a CloudFront distribution, and how is it different from an origin?
- Which components are managed by the trainer, and which are mine to configure?
- How will development and production hostnames differ?

### Apply and verify

Review the architecture diagram. Draw the request path, label each service's job, list the hostnames, and mark trainer-managed components. Explain the flow from memory before creating resources.

## 2. Cloudflare DNS

### Questions to research

- What is the difference between an A record and a CNAME record?
- What does DNS propagation mean?
- What does Cloudflare Proxied (orange cloud) do compared with DNS-only (grey cloud)?
- Why should the hostname point to CloudFront instead of exposing the S3 bucket?
- What happens if DNS points to CloudFront before the distribution accepts that hostname?

### Apply and verify

Open Cloudflare Dashboard → your domain → DNS → Records. Inspect existing records and identify the application hostname and current target. Confirm whether the zone is shared and who may change it. Configure the application record only after the CloudFront distribution and alternate domain name are ready. Check DNS resolution and confirm the hostname reaches the expected site.

## 3. Cloudflare proxy and TLS

### Questions to research

- Which service receives a visitor's request first when Cloudflare proxying is enabled?
- Which service retrieves website objects from S3?
- What are the two HTTPS connections in this design?
- How do Off, Flexible, Full, and Full (strict) TLS modes differ?
- What does Full (strict) validate, and why must the CloudFront certificate be valid for the hostname?
- How do ACM certificate validation and Cloudflare DNS records interact?

### Apply and verify

Trace encryption from visitor to Cloudflare and from Cloudflare to CloudFront. Check certificate names, validation status, and CloudFront certificate region. Test HTTPS for both hostnames and inspect the browser's certificate details.

## 4. CloudFront, S3, and tenant paths

### Questions to research

- What is an S3 bucket, and how do prefixes represent tenant folders?
- What is the difference between a CloudFront origin and a distribution?
- What is Origin Access Control (OAC), and how does it differ from OAI?
- How does OAC sign requests to S3?
- What permissions does the S3 bucket policy need for CloudFront access?
- Why should the bucket remain private?
- How do CloudFront behaviors and path patterns such as `/shop/*` and `/blog/*` select an origin or configuration?
- How do behavior priority, cache policies, origin request policies, and allowed methods affect a request?

### Apply and verify

Prepare sample tenant content and identify its S3 object paths. Configure the private S3 origin and investigate its OAC and bucket permissions. Test the same object through its direct S3 URL and through CloudFront. Test `/shop/`, `/blog/`, and an unmatched path; explain which behavior handles each request.

## 5. Encryption with KMS

### Questions to research

- What does encryption at rest protect?
- What is a customer-managed symmetric KMS key?
- What's the difference between a KMS key ID, ARN, and alias?
- How do a KMS key policy and IAM permissions work together?
- Who can administer the key, who can encrypt, and who can decrypt?
- Why does S3 need permission to use the KMS key?
- How does S3 server-side encryption with KMS (SSE-KMS) protect an object?
- What happens if a user can access an S3 object but lacks permission to use its KMS key?
- Will CloudFront eventually need permission to decrypt S3 objects, and which identity would need that access?
- Where can automatic key rotation status be checked in the AWS Console?
- What does Terraform do to a KMS key when it destroys the resource, and how does the nine-day deletion window affect that process?
- What happens to encrypted S3 objects if the KMS key is scheduled for deletion?

### Apply and verify

Inspect the bucket encryption settings and a sample object's properties. Record the encryption method and key identifier. Review the key policy and identify who can administer, encrypt, and decrypt. Check automatic rotation status in the AWS Console. Research the configured nine-day deletion window and what Terraform destroy schedules; do not schedule deletion as a test. Explain how losing the key would affect encrypted S3 objects, and identify whether CloudFront needs decrypt permission for the planned delivery path.

## 6. AWS WAF and request protection

### Questions to research

- What is a WAF Web ACL, and how is it associated with CloudFront?
- What are WAF rules, rule groups, and IP sets?
- How do allow and block actions work, and how does rule priority affect evaluation?
- How can source IP restrictions be applied?
- Where can WAF logs be inspected?
- What could happen if Cloudflare IP ranges are blocked?

### Apply and verify

Identify the expected allowed sources and the Web ACL's CloudFront association. Test with suitable allowed and restricted clients. Inspect the matching rule, request result, and available logs.

## 7. CloudFront Functions and development access

### Questions to research

- What is a CloudFront Function, and what events can trigger it?
- How do viewer request and viewer response differ?
- How can a function rewrite a URI for directory or index-page requests?
- What request headers can it inspect, and what are the JavaScript runtime limits?
- How are functions associated with behaviors, tested, and published?
- How should development access differ from production access?
- Why is a password in public JavaScript or a browser response not secret?
- What are the limits of a simple function-based password check compared with proper authentication?

### Apply and verify

Test the root path, a directory path without an HTML filename, development access without credentials, and development access with valid credentials. Confirm production behavior separately. Record status codes and response behavior; do not treat a client-visible password as secure.

## 8. Signed access to content

### Questions to research

- What is the difference between public content and content restricted by signed URLs or signed cookies?
- What are trusted key groups and public/private key pairs?
- How are a signature and expiration time used to control access?
- How does protecting one file differ from authenticating an entire website?

### Apply and verify

Identify which content, if any, should require signed access. Test a request with no signature, a valid signature, and an expired signature. Explain each result.

## 9. CDN caching and cache clearing

### Questions to research

- What are a cache hit, cache miss, cache key, and TTL?
- How do Cloudflare and CloudFront each cache a response?
- How can response headers help identify which layer served content?
- What is the difference between a CloudFront invalidation and a Cloudflare purge?
- If only one CDN's cache is cleared, can the other still serve an old copy?

### Apply and verify

Upload a sample HTML, CSS, or image file, request it through the hostname, then change it. Inspect response headers and observe whether stale content remains. Determine which cache contains it, clear the relevant cache, and retest.

## 10. Final end-to-end check

| Scenario | What to test and record |
| --- | --- |
| Direct S3 access | Is public access denied? Record the response. |
| CloudFront access | Is the expected website object delivered? |
| Development hostname | Is the intended access check applied? |
| Production hostname | Does it serve the production experience? |
| WAF | Are allowed and restricted requests handled as expected? |
| Signed content | Do missing, valid, and expired signatures behave differently? |
| HTTPS | Does the hostname present a valid certificate? |
| Updated asset | Which CDN cache needed clearing before the change appeared? |

For every topic, keep a short record: **question → source → answer in my own words → what I configured or inspected → test evidence → what I can explain now**. Use official AWS and Cloudflare documentation for service behavior, and record project-specific decisions from the architecture diagram or trainer.
