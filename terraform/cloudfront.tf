resource "aws_cloudfront_response_headers_policy" "static_site_security" {
  name = "StaticSiteSecurityHeaders"

  security_headers_config {
    strict_transport_security {
      access_control_max_age_sec = 63072000
      include_subdomains         = true
      preload                    = true
      override                   = true
    }

    frame_options {
      frame_option = "DENY"
      override     = true
    }

    content_type_options {
      override = true
    }

    referrer_policy {
      referrer_policy = "strict-origin-when-cross-origin"
      override        = true
    }
  }
}

resource "aws_cloudfront_function" "folder_index" {
  name    = "${replace(var.domain_name, ".", "-")}-folder-index"
  comment = "Folder indexes and trailing slashes on ${var.domain_name}"
  runtime = "cloudfront-js-2.0"
  code    = templatefile("${path.module}/functions/folder-index.js", { domain_name = var.domain_name })
}

resource "aws_cloudfront_origin_access_control" "site" {
  name                              = "cloud-antoinedelia-fr-site"
  description                       = "Signed access from CloudFront to the private website bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "dist" {
  origin {
    domain_name              = aws_s3_bucket.site.bucket_regional_domain_name
    origin_id                = aws_s3_bucket.site.id
    origin_access_control_id = aws_cloudfront_origin_access_control.site.id
  }

  enabled             = true
  default_root_object = "index.html"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  aliases = [var.domain_name]

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = aws_s3_bucket.site.id

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    compress               = true
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400

    function_association {
      event_type   = "viewer-request"
      function_arn = aws_cloudfront_function.folder_index.arn
    }

    response_headers_policy_id = aws_cloudfront_response_headers_policy.static_site_security.id
  }

  viewer_certificate {
    acm_certificate_arn = aws_acm_certificate_validation.cert.certificate_arn
    ssl_support_method  = "sni-only"
  }

  # One error page per distribution: French, the default language
  custom_error_response {
    error_code            = "404"
    error_caching_min_ttl = 0
    response_code         = "404"
    response_page_path    = "/fr/404.html"
  }
}
