using BillingService.Services;
using SoapCore;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();
builder.Services.AddSingleton<IBillingService, BillingServiceImpl>();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseAuthorization();
app.MapControllers();

// Endpoint SOAP
app.UseSoapEndpoint<IBillingService>("/BillingService.asmx", new SoapEncoderOptions());

// Health check
app.MapGet("/health", () => Results.Ok(new { 
    status = "healthy", 
    service = "Billing Service",
    timestamp = DateTime.UtcNow
}));

app.MapGet("/", () => "Billing Service SOAP - WSDL: /BillingService.asmx?wsdl");

app.Run();
