`timescale 1ns / 1ps

module lpf_butter_tb;
    reg clk;
    reg rst;
    reg signed [15:0] xn;
    wire signed [15:0] yn;
    integer fin, fout, xi;
    lpf_butter uut(
        .clk(clk),
        .rst(rst),
        .xn(xn),
        .yn(yn));
    always #5 clk=~clk;
    initial 
    begin
        clk=0;
        rst=1;
        xn=0;
        #20;
        rst=0;
        fin= $fopen("D:/Engineering/Projects/FIR fiter/input.txt","r");
        fout= $fopen("D:/Engineering/Projects/FIR fiter/output_v.txt","w");
        if (fin==0)
        begin
            $display("ERROR: File not found");
            $finish;
        end
        else 
        begin
            while ($fscanf(fin, "%d\n", xi)==1) 
            begin
                @(negedge clk);
                while (!uut.en) 
                    @(negedge clk);
                xn=xi;
                @(negedge clk);
                $fdisplay(fout, "%0d", yn);
                $fflush(fout);
            end
            $fclose(fin);
            $fclose(fout);
            $display("Finished. Results saved in output.txt");
            $finish;
        end
    end
endmodule