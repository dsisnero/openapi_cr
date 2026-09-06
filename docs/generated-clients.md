# Generated Clients

The Crystal generator follows Kiota's request-builder shape while keeping the
public surface natural for Crystal: a root client exposes namespaces, request
builders expose HTTP operations, and models use `Serde::Auto`.

## Typed Query Parameters

When an operation declares query parameters, generation creates a typed model
and a concise namespace factory. For Microsoft Graph messages:

```crystal
query = Me::Messages.get_query_parameters
query.top = 50
query.select = ["from", "receivedDateTime", "subject"]

configuration = MsGraphMessages::RequestConfiguration.new
configuration.query_parameters = query
response = client.me.messages.get(configuration).receive?
```

The longer generated class remains available, but the factory is the preferred
application-facing API. A factory is specific to an HTTP operation, so a
namespace may expose both `get_query_parameters` and `post_query_parameters`.

## OData Query Parameters and Counts

OpenAPI descriptions commonly encode OData names in URI templates. The
generator accepts normal OData names in Crystal and applies encoding at the
HTTP boundary:

```crystal
query.count = true # sends $count=true
query.top = 50     # sends $top=50
```

For Microsoft Graph collection responses, `@odata.count` is generated as
`odata_count` and `@odata.nextLink` as `odata_next_link`:

```crystal
if response = client.me.messages.get(configuration).receive?
  puts response.odata_count
  response.value.try(&.each { |message| puts message.subject })
end
```

`$count=true` asks Graph for the total number of resources matching the query.
`$top=50` asks for up to 50 items in a page; the service may return fewer.

## Authentication and HTTP Failures

The generated client receives its adapter from helpers such as `with_pat` or
from application code. See [Authentication](authentication.md) for secure
credential storage and Microsoft Graph device-code login.

Request methods return Channels because the stdlib adapter performs HTTP work
in a fiber. Use `receive?`; `nil` means the request did not yield a successful
typed response. The adapter writes the request URL and HTTP status to standard
error, which is the immediate diagnostic signal for errors such as Graph 401.
