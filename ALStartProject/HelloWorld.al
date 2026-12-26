// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

namespace DefaultPublisher.ALProject1;

using Microsoft.Sales.Customer;

pageextension 50100 CustomerListExt extends "Customer List"
{
    trigger OnOpenPage();
    begin
        Message('App published: Hello world');
    end;
    // var
    //     result: Integer;
    // begin
    //     // The following line will trigger the warning
    //     // AA0001 "There must be exactly one space character on each side 
    //     // of a binary operator such as := + - AND OR =." 
    //     result := 2 + 2;
    //     Message('2 + 2 = ' + Format(result));
    // end;
}