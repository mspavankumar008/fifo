class rd_tx()
	rand bit rd_en;
	rand [`width-1:0]rdata;
	bit empty;
	bit underflow;
	function void print(input string trans="read transctions");
		$display("___________%0s_______",trans);
		$display("rdata=%0d",rdata);
		$display("rd_en=%0b",rd_en);
		$display("empty=%0b | underflow=%0b",empty,underflow);
	endfunction
endclass
