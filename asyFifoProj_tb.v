`include "asyFifoProj.v"
module top;
parameter DEPTH=16;
parameter DATA_WIDTH=12;
parameter PTR_WIDTH=$clog2(DEPTH);

//inout ports
reg rd_clk,wr_clk,rst,rdEn_i,wrEn_i;
reg [DATA_WIDTH-1:0] wdata_i;
wire full_o,empty_o,underflw_o,overflw_o;
wire [DATA_WIDTH-1:0] rdata_o;
integer i;
reg[25*8:0] testcase;

asyfifo #(.DEPTH(DEPTH),.DATA_WIDTH(DATA_WIDTH)) dut(
	.wr_clk(wr_clk),
	.rd_clk(rd_clk),
	.rst(rst),
	.rdEn_i(rdEn_i),
	.wrEn_i(wrEn_i),
	.rdata_o(rdata_o),
	.wdata_i(wdata_i),
	.full_o(full_o),
	.empty_o(empty_o),
	.underflw_o(underflw_o),
	.overflw_o(overflw_o));
initial begin
	rd_clk=1;
	forever #5 rd_clk=~rd_clk;
end
initial begin
	wr_clk=1;
	forever #8 wr_clk=~wr_clk;
end

initial begin
	rst_fifo();
	testcase="5r_5w_test";
	case(testcase)
		"5r_5w_test":begin
			write_fifo(0,5);
			read_fifo(0,5);
		end
		"1r_1w_test":begin
			write_fifo(0,1);
			read_fifo(0,1);
		end
		"r_w_test":begin
			write_fifo(0,DEPTH);
			read_fifo(0,DEPTH);
		end
		"empty_test":begin
			write_fifo(0,0);
			read_fifo(0,DEPTH);
		end
		"full_test":begin
			write_fifo(0,DEPTH+10);
			read_fifo(0,DEPTH);
		end
		"1wr_test":begin
			write_fifo(0,1);
		end
		"1rd_test":begin
			read_fifo(0,1);
		end

	endcase
	#100;
	$finish();
end
task rst_fifo();
	begin
		rst=1;
		rdEn_i=0;
		wrEn_i=0;
		wdata_i=0;
		repeat(2) @(posedge wr_clk);
		rst=0;
	end
endtask

task write_fifo(input integer st_loc,input integer end_loc);
	begin
		for(i=st_loc;i<end_loc;i=i+1)begin
			@(posedge wr_clk);
			wrEn_i=1;
			wdata_i=$random();
			$display("Time=%0t | Writing: %0d", $time, wdata_i);
		end
			@(posedge wr_clk);
			wrEn_i=0;
			wdata_i=0;	
		end
endtask
task read_fifo(input integer st_loc,input integer end_loc);
	begin
			$display("------Reading-------");
			rdEn_i=1;
			@(posedge rd_clk)
		for(i=st_loc;i<end_loc;i=i+1)begin
			@(posedge rd_clk);
		//	rdEn_i=1;
			$display("Time=%0t | Reading: %0d", $time, rdata_o);
		end
			@(posedge rd_clk);
			rdEn_i=0;	
	end
endtask
endmodule

