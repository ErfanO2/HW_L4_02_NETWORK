# Content Delivery Network (CDN)

## 1. What is a CDN?

A Content Delivery Network (CDN) is a geographically distributed network of servers that delivers web content to users.

A CDN commonly caches static content such as images, CSS, JavaScript, and downloadable files. Depending on the service and configuration, it can also accelerate dynamic traffic, protect applications, and absorb traffic spikes.

## 2. How a CDN reduces latency

Without a CDN, a user may need to retrieve content from an origin server that is geographically far away. Network distance and routing can increase round-trip time.

With a CDN:
1. Copies of cacheable content are stored on edge servers in multiple locations.
2. A user request is directed to an appropriate CDN edge location.
3. If the requested content is cached and still valid, the edge server responds directly.
4. If it is not cached or has expired, the CDN may retrieve it from the origin, cache it according to its rules, and return it.

Serving content from a nearby edge server can reduce network distance, round-trip time, and load on the origin server. The improvement depends on user location, cache hit rate, content type, and CDN routing.

## 3. Origin server vs edge server

| Feature | Origin server | Edge server |
|---|---|---|
| Main role | Holds the original application/content or generates responses | Serves cached content and performs edge functions |
| Location | Usually the provider's main hosting environment | Distributed across CDN points of presence |
| Request behavior | Receives requests when content is not cached or dynamic processing is needed | Can answer requests close to users when content is available |
| Main benefit | Source of truth for content | Lower latency and reduced origin load |

A CDN does not eliminate the origin server. The origin remains the source for content that is not available in the edge cache or must be generated dynamically.
