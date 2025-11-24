using Microsoft.AspNetCore.Builder;
using Microsoft.Data.SqlClient;
using Dapper;
using System.Text.Json;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

string connectionString = Environment.GetEnvironmentVariable("CONNECTION_STRING") ?? "Server=localhost;Database=ordersdb;User Id=sqladminuser;Password=pass;";

app.MapPost("/orders", async (HttpRequest req) => {
    var order = await JsonSerializer.DeserializeAsync<OrderCreate>(req.Body);
    var id = Guid.NewGuid();
    using var conn = new SqlConnection(connectionString);
    await conn.ExecuteAsync("INSERT INTO Orders (Id, UserId, Status) VALUES (@Id,@UserId,@Status)", new { Id = id, UserId = order.UserId, Status = "Created" });
    return Results.Ok(new { orderId = id, status = "created" });
});

app.MapGet("/orders/{id}", async (string id) => {
    using var conn = new SqlConnection(connectionString);
    var row = await conn.QueryFirstOrDefaultAsync("SELECT Id, UserId, Status FROM Orders WHERE Id=@Id", new { Id = id });
    return row is null ? Results.NotFound() : Results.Ok(row);
});

app.Run();

public record OrderCreate(string UserId, List<OrderItem> Items);
public record OrderItem(string Sku, int Qty);
