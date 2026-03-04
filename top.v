`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/03/2026 08:37:50 PM
// Design Name: 
// Module Name: top
// Project Name: PRIME NUMBER
// Target Devices: 
// Tool Versions: 
// Description: This code in verilog can find all the prime numbers between any 2 values. First value being the starting number and second value being the ending number
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top();
//Find prime numbers between MIN_VAL and MAX_VAL
parameter MIN_VAL=10;
parameter MAX_VAL=100;
integer i,j,count; // i and j are loop variables ad count keeps a track of all the prime numbers
 reg prime_f; 
 
 initial begin
 count=0;
 for(i=MIN_VAL;i<=MAX_VAL;i=i+1)begin
 prime_f=1; // this flag is set to 1 when a prime number is found. We set the flag initially to 1
  for(j=2;j<=i**0.5;j=j+1)
  begin
  if(i%j==0)
  begin
 
   prime_f=0;
   
      end  //end of if
   end //end of j for loop 
   
   if(prime_f==1)
   begin
   $display("Prime Number: %0d",i);
   count=count+1;
   end //end of if 
   end // enf of i for loop 
   $display("Total number of prime numbers between %0d and %0d are %0d",MIN_VAL,MAX_VAL,count);
   end // end of initial block
   endmodule 
   






