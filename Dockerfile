FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
EXPOSE 10000

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ["TyrusLocksmith.csproj", "./"]
RUN dotnet restore "TyrusLocksmith.csproj"
COPY . .
RUN dotnet build "TyrusLocksmith.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "TyrusLocksmith.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "TyrusLocksmith.dll"]