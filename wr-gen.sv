class wr_gen;
	wr_tx tx;
	task run();
	tx=new();
	case(fifo_common::testname)
		"full":begin
			fifo_common::full_count=`fifo_size;
			writes(`fifo_size);
		assert(tx.randomize() with {tx.wr_en==1;})	
			tx.print();
			end
		"overflow":begin
			writes(`fifo_size+1)
		assert(tx.randomize() with {tx.wr_en==1;})	
			tx.print();
			end
	endcase
endclass
