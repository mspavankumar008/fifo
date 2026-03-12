`define width 8
`define fifo_size 16
`define ptr_width $clog2(`fifo_size)
//design of Asynchronous FIFO.
module asyn_fifo(wr_clk,rd_clk,res,wr_en,rd_en,wdata,rdata,full,empty,underflow,overflow);
	input wr_clk,rd_clk,res,wr_en,rd_en;
	input [`width-1:0]wdata;
	output reg [`width-1:0]rdata;
	output reg full,empty,underflow,overflow;

	reg[`width-1:0]fifo[`fifo_size-1:0];
	reg[PTR_WIDTH-1:0]wr_ptr,rd_ptr,wr_ptr_rd_clk,rd_ptr_wr_clk;
	reg wr_toggle_f,rd_toggle_f,wr_toggle_f_rd_clk,rd_toggle_f_wr_clk;
	
	integer i;

	always @(posedge wr_clk) begin
		if(res==1) begin
			rdata=0;
			full=0;
			empty=1;
			overflow=0;
			underflow=0;
			wr_ptr=0;
			rd_ptr=0;
			wr_ptr_rd_clk=0;
			rd_ptr_wr_clk=0;
			wr_toggle_f=0;
			rd_toggle_f=0;
			wr_toggle_f_rd_clk=0;
			rd_toggle_f_wr_clk=0;
			for(i=0;i<`fifo_size;i=i+1) fifo[i]=0;
		end
		else begin
			if(wr_en==1) begin
				if(full==1) overflow=1;
				else begin
					fifo[wr_ptr]=wdata;
                  if(wr_ptr==`fifo_size-1) begin
						wr_ptr=0;
						wr_toggle_f=~wr_toggle_f;
					end
					else wr_ptr=wr_ptr+1;
				end
			end
		end
	end

	always @(posedge rd_clk) begin
		if(res==0) begin
			if(rd_en==1) begin
				if(empty==1) underflow=1;
				else begin
					rdata=fifo[rd_ptr];
					if(rd_ptr==`fifo_size-1) begin
						rd_ptr=0;
						rd_toggle_f=~rd_toggle_f;
					end
					else rd_ptr=rd_ptr+1;
				end
			end
		end
	end

	always @(posedge wr_clk)begin
		rd_ptr_wr_clk <=rd_ptr;
		rd_toggle_f_wr_clk<=rd_toggle_f;
	end
	always @(posedge rd_clk) begin
		wr_ptr_rd_clk<=wr_ptr;
		wr_toggle_f_rd_clk<=wr_toggle_f;
	end

	always @(*) begin
		if(wr_ptr==rd_ptr_wr_clk && wr_toggle_f!=rd_toggle_f_wr_clk) full=1;
		else full=0;
		
		if(wr_ptr_rd_clk==rd_ptr && wr_toggle_f_rd_clk==rd_toggle_f) empty=1;
		else empty=0;
	end
endmodule
