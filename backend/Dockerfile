# Use .NET SDK image for building
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy project file and restore dependencies
COPY ["EmployeeManagement.csproj", "./"]
RUN dotnet restore "EmployeeManagement.csproj"

# Copy all source code
COPY . .

# Build the project
RUN dotnet build "EmployeeManagement.csproj" -c Release -o /app/build

# Publish the project
FROM build AS publish
RUN dotnet publish "EmployeeManagement.csproj" -c Release -o /app/publish

# Use runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
EXPOSE 5024

# Copy published files from build stage
COPY --from=publish /app/publish .

ENTRYPOINT ["dotnet", "EmployeeManagement.dll"]

