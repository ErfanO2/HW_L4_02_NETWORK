# Content Delivery Network (CDN)

## 1. What is a CDN?

A Content Delivery Network (CDN) is a group of servers in different locations that helps deliver website content to users faster.

A CDN stores copies of files such as images, CSS, JavaScript, and videos on its servers. This way, users can get these files from a server closer to them instead of always connecting to the main server.

## 2. How does a CDN reduce latency?

Without a CDN, users may need to get website content from a server that is far away. This can make the website slower.

With a CDN:

1. Copies of website files are stored on servers in different locations.
2. When a user requests a file, the request is sent to a suitable CDN server.
3. If the file is already stored there, the CDN sends it directly to the user.
4. If the file is not available, the CDN gets it from the main server and may store a copy for future requests.

This can reduce loading time and also reduce the amount of work done by the main server.

## 3. Origin server vs Edge server

| Feature | Origin server | Edge server |
|---|---|---|
| Main role | Stores the original content | Stores copies of content and sends them to users |
| Location | Main hosting location | Different locations around the world |
| Main job | Provides original content when needed | Delivers cached content to nearby users |
| Main benefit | Keeps the original data | Helps websites load faster |

A CDN does not replace the origin server. The origin server is still needed when content is not available on an edge server or when a request needs to be processed by the main application.