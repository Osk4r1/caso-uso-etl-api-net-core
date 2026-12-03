
using System.Diagnostics;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

// Configuración del paquete SSIS
string dtexec = @"C:\Program Files\Microsoft SQL Server\160\DTS\Binn\DTExec.exe";

string package = Path.Combine(
    AppContext.BaseDirectory,
    "packages",
    "CasoBeneficioDetalle.dtsx"
);

// Endpoint de salud
app.MapGet("/api/health", () =>
{
    return Results.Ok(new
    {
        estado = "UP",
        servicio = "ETL Execution API"
    });
});

// Endpoint para ejecutar el ETL
app.MapPost("/api/etl/beneficios", async () =>
{
    if (!File.Exists(dtexec))
    {
        return Results.Problem(
            "No se encontró DTExec.exe",
            statusCode: 500
        );
    }

    if (!File.Exists(package))
    {
        return Results.Problem(
            "No se encontró el paquete DTSX",
            statusCode: 404
        );
    }

    var startInfo = new ProcessStartInfo
    {
        FileName = dtexec,
        WorkingDirectory = Path.GetDirectoryName(package)!,
        UseShellExecute = false,
        RedirectStandardOutput = true,
        RedirectStandardError = true,
        CreateNoWindow = true
    };

    startInfo.ArgumentList.Add("/F");
    startInfo.ArgumentList.Add(package);

    using var process = new Process
    {
        StartInfo = startInfo
    };

    try
    {
        process.Start();

        var outputTask = process.StandardOutput.ReadToEndAsync();
        var errorTask = process.StandardError.ReadToEndAsync();

        await process.WaitForExitAsync();

        string output = await outputTask;
        string error = await errorTask;

        if (process.ExitCode != 0)
        {
            return Results.Json(new
            {
                proceso = "ETL_Beneficios",
                estado = "FAILED",
                codigo = process.ExitCode,
                resultado = output,
                error = error
            }, statusCode: 500);
        }

        return Results.Ok(new
        {
            proceso = "ETL_Beneficios",
            estado = "SUCCESS",
            mensaje = "Proceso ETL ejecutado correctamente",
            codigo = process.ExitCode,
            resultado = output
        });
    }
    catch (Exception ex)
    {
        return Results.Problem(
            $"Error ejecutando el paquete: {ex.Message}",
            statusCode: 500
        );
    }
});

app.Run();
