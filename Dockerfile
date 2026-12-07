# Build: docker build -t youtube-proxy .
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY YouTubeVideoPlaybackProxy/YouTubeVideoPlaybackProxy.csproj ./YouTubeVideoPlaybackProxy/
RUN dotnet restore ./YouTubeVideoPlaybackProxy/YouTubeVideoPlaybackProxy.csproj
COPY YouTubeVideoPlaybackProxy/ ./YouTubeVideoPlaybackProxy/
RUN dotnet publish ./YouTubeVideoPlaybackProxy/YouTubeVideoPlaybackProxy.csproj \
    --configuration Release --no-restore --output /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
ENV ASPNETCORE_HTTP_PORTS=8080
EXPOSE 8080
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "YouTubeVideoPlaybackProxy.dll"]
