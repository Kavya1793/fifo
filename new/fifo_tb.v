module fifo_tb;
    reg clk,rst;
    reg rd,wr;
    reg [7:0] data;
    wire [7:0]out;
    wire full, empty;
    integer i;
    fifo dut(.clk(clk),.rst(rst),.data(data),.out(out),.full(full),.empty(empty),.rd(rd),.wr(wr));
    initial begin
    clk=0;
    forever #5clk=~clk;
    end
    task initialise; begin
    rst=0;rd=0;wr=0;data=0;
    end
    endtask
    task reset(); begin
    @(negedge clk)
    rst=1;
    @(negedge clk)
    rst=0;
    end
    endtask
    task write(input[7:0]i);
    begin
    @(negedge clk)
    wr=1;
    data=i;
    @(negedge clk)
    wr=0;
    end
    endtask
    task read(); begin
    @(negedge clk)
    rd=1;
    @(negedge clk)
    rd=0;
    end
    endtask
    initial
    begin
    initialise;
    reset;
    for(i=0;i<16;i=i+1)
    write(i);#10;
    for(i=0;i<16;i=i+1)
    read();
    #10;
    $finish;
    end
    
endmodule
