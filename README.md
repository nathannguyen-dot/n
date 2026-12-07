# YouTube Video Playback Proxy

A small ASP.NET Core app that displays a YouTube video in a full-screen embedded player. It can be run locally or deployed as a Docker container. This is an embed wrapper, not a video downloader or a way to bypass YouTube restrictions.

## Run from a terminal

### With Docker

From the repository root:

```sh
docker build -t youtube-proxy .
docker run --detach --name youtube-proxy --restart unless-stopped \
  --publish 8080:8080 youtube-proxy
```

Open `http://localhost:8080/?v=dQw4w9WgXcQ` and replace the example with the 11-character ID from the YouTube video URL. For example, the ID is `dQw4w9WgXcQ` in `https://www.youtube.com/watch?v=dQw4w9WgXcQ`.

To stop and remove the container:

```sh
docker rm --force youtube-proxy
```

### With the .NET SDK

Install the .NET 10 SDK, then run from the project directory:

```sh
cd YouTubeVideoPlaybackProxy
dotnet run --urls http://0.0.0.0:8080
```

Then open `http://localhost:8080/?v=dQw4w9WgXcQ`.

## Deploy on a server

Run the Docker commands on a server with Docker installed, and allow inbound traffic to port 8080. For a public-facing deployment, put the app behind a TLS-enabled reverse proxy and use HTTPS. YouTube playback is subject to YouTube availability, account settings, regional restrictions, and its terms.

## Requirements

- Docker, or
- .NET 10 SDK and ASP.NET Core

## License

Apache License 2.0. See [LICENSE.txt](LICENSE.txt). Provided as-is, without warranties; use at your own risk.
