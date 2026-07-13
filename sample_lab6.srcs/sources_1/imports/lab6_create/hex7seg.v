module hex7seg(
    input [3:0] hex,
    output [6:0] seg
);

wire n0 = hex[0];
wire n1 = hex[1];
wire n2 = hex[2];
wire n3 = hex[3];

//Segment A
assign seg[0] = 
    (~n3 & ~n2 & ~n1 & n0) |   
    (~n3 & n2 & ~n1 & ~n0) |   
    (n3 & ~n2 & n1 & n0)   |   
    (n3 & n2 & ~n1 & n0);  

//Segment B
    assign seg[1] = 
    (~n3 & n2 & ~n1 & n0) |   
    (~n3 & n2 & n1 & ~n0) |   
    (n3 & ~n2 & n1 & n0) |    
    (n3 & n2 & ~n1 & ~n0) |   
    (n3 & n2 & n1 & ~n0) |    
    (n3 & n2 & n1 & n0);    
//Segment C  

assign seg[2] = 
    (~n3 & ~n2 & n1 & ~n0) |  
    (n3 & n2 & ~n1 & ~n0) |   
    (n3 & n2 & n1 & ~n0) |    
    (n3 & n2 & n1 & n0);  

//Segment D
assign seg[3] = 
    (~n3 & ~n2 & ~n1 & n0) | 
    (~n3 & n2 & ~n1 & ~n0) |  
    (~n3 & n2 & n1 & n0)  |  
    (n3 & ~n2 & n1 & ~n0) |   
    (n3 & ~n2 & ~n1 & n0) |
    (n3 & n2 & n1 & n0); 

// Segment E

assign seg[4] = 
    (~n3 & ~n2 & ~n1 & n0) |   
    (~n3 & ~n2 & n1 & n0)  |  
    (~n3 & n2 & ~n1 & ~n0) |   
    (~n3 & n2 & ~n1 & n0)  |   
    (~n3 & n2 & n1 & n0)   |   
    (n3 & ~n2 & ~n1 & n0);      

//Segment F
assign seg[5] = 
    (~n3 & ~n2 & ~n1 & n0) |  
    (~n3 & ~n2 & n1 & ~n0)  |  
    (~n3 & ~n2 & n1 & n0) |    
    (~n3 & n2 & n1 & n0)  |    
    (n3 & n2 & ~n1 & n0); 
//Segment G

// 1101
assign seg[6] = 
    (~n3 & ~n2 & ~n1 & ~n0) |  
    (~n3 & ~n2 & ~n1 & n0)  |   
    (~n3 & n2 & n1 & n0)    |  
    (n3 & n2 & ~n1 & ~n0);     
endmodule