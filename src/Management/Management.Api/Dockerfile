FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS base
USER $APP_UID
WORKDIR /app
EXPOSE 8080

ENV ASPNETCORE_URLS=http://*:8080

FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src
COPY ["src/Management/Management.Api/Management.Api.csproj", "src/Management/Management.Api/"]
COPY ["src/Management/Management.Application/Management.Application.csproj", "src/Management/Management.Application/"]
COPY ["src/Management/Management.Domain/Management.Domain.csproj", "src/Management/Management.Domain/"]
COPY ["src/Management/Management.Infrastructure/Management.Infrastructure.csproj", "src/Management/Management.Infrastructure/"]
RUN dotnet restore "src/Management/Management.Api/Management.Api.csproj"
COPY src/Management/ .
WORKDIR "/src/Management.Api"
RUN dotnet build "Management.Api.csproj" -c $BUILD_CONFIGURATION -o /app/build


FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "Management.Api.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Management.Api.dll"]