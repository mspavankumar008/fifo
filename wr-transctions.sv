class wr_tx()
	rand bit wr_en;
	rand [`width-1:0]wdata;
	bit full;
	bit overflow;
	function void print(input string trans="write transctions");
		$display("___________%0s_______",trans);
		$display("wdata=%0d",wdata);
		$display("wr_en=%0b",wr_en);
		$display("full=%0b | overflow=%0b",full,overflow);
	endfunction
endclass
