namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;


permissionset 50101 GeneratedPermission
{
    Assignable = true;
    Permissions = tabledata "Customer Visit" = RIMD,
        table "Customer Visit" = X,
        report "Customer Visits Report" = X,
        codeunit "Sales Post Subscribers" = X,
        page "Customer Visit API" = X,
        page "Customer Visits" = X,
        page "Customer Visits FactBox" = X;
}