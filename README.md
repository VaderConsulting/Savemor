# Savemor

C# ASP.NET website for Savemor Pharmacy: catalogue, search, cart, and related products. The Web Forms app (SavemorWeb) lists product categories with advertised savings, searches by brand, illness, or condition, shows store locations, and finds related products (same end-use or condition) versus similar products (same active ingredient) via LINQ-to-SQL. Database is a .NET 4.5 LINQ-to-SQL library over the Savemor SQL Server catalogue; DatabaseModel is a .NET 3.5 product DTO; Web v2 is an ASP.NET MVC 5 / Web API shell for the same Database library. Open `Savemor.sln` in Visual Studio (the solution also references a Core SQL VB.NET project that lives outside this folder).

**Source last updated:** 2014-01-23  
**Language:** C#  
**Target:** v3.5, v4.5  
**Output:** Library

## What it is

C# ASP.NET website for Savemor Pharmacy: catalogue, search, cart, and related products. The Web Forms app (SavemorWeb) lists product categories with advertised savings, searches by brand, illness, or condition, shows store locations, and finds related products (same end-use or condition) versus similar products (same active ingredient) via LINQ-to-SQL. Database is a .NET 4.5 LINQ-to-SQL library over the Savemor SQL Server catalogue; DatabaseModel is a .NET 3.5 product DTO; Web v2 is an ASP.NET MVC 5 / Web API shell for the same Database library. Open `Savemor.sln` in Visual Studio (the solution also references a Core SQL VB.NET project that lives outside this folder).

## Solution structure

| Project | Language | Path |
|---------|----------|------|
| `SavemorWeb` | C# | `Web/SavemorWeb.csproj` |
| `Database` | C# | `Database/Database.csproj` |
| `SavemorWeb2` | C# | `Web v2/SavemorWeb2.csproj` |
| `DatabaseModel` | C# | `DatabaseModel/DatabaseModel.csproj` |

## How to open

Open `Savemor.sln` in Visual Studio.

## Requirements

- Visual Studio 2013, .NET Framework 3.5, .NET Framework 4.5

## Attribution and provenance

Working copy from my Historical Dev folder.

- **Assembly company:** Vader Consulting
- **Assembly copyright:** Copyright ©  2013, Copyright ©  2014, Copyright © Vader Consulting 2013

## License

MIT. See `LICENSE`.
