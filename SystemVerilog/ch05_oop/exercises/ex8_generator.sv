// Chapter 5 exercise 8: an array of 5 Transaction handles, filled by a
// generator task (passed by ref) that builds and transmits each object.

class Transaction;
  bit [7:0] addr;
endclass

program automatic test;

  initial begin
    Transaction tarray[5];               // 5 handles, all null
    generator(tarray);                   // hand the whole array to the task
  end

  // ref: the task works on the caller's own handles, not on copies
  task generator(ref Transaction tarray[5]);
    foreach (tarray[i]) begin            // i = 0, 1, 2, 3, 4
      tarray[i] = new();                 // build an object for this handle
      tarray[i].addr = i;                // give each object a different addr
      transmit(tarray[i]);               // send it out
    end
  endtask

  task transmit(Transaction tr);
    $display("addr = %0d", tr.addr);
  endtask : transmit

endprogram
