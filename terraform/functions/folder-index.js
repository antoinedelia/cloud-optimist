// CloudFront Function, run on every request before the cache.
// The bucket is private, so S3 website hosting no longer resolves folders.

function handler(event) {
  const request = event.request;
  const path = request.uri;

  // Pages end with a slash, files have an extension
  const lastPart = path.slice(path.lastIndexOf('/') + 1);
  if (lastPart && !lastPart.includes('.')) {
    return {
      statusCode: 301,
      statusDescription: 'Moved Permanently',
      headers: {
        location: { value: `https://${domain_name}$${path}/$${getQuery(request.querystring)}` },
      },
    };
  }

  if (path.endsWith('/')) request.uri = `$${path}index.html`;
  return request;
}

function getQuery(querystring) {
  const parts = [];
  for (const name in querystring) {
    const param = querystring[name];
    const values = param.multiValue || [param];
    values.forEach((item) => parts.push(item.value ? `$${name}=$${item.value}` : name));
  }
  return parts.length ? `?$${parts.join('&')}` : '';
}
