module basic_ram 
#(
	parameter ADDR_LEN = 10, // Endereço com tamanho de 10 bits
	parameter SIZE = 1 << ADDR_LEN // Quantidade de gavetas 2^10 = 1024
)
(
	input clk, // Memória sincrona

	// Para escrever na memoria
	input 	    wr_enable,
	input  [7:0] wr_data,
	input  [ADDR_LEN-1:0] wr_addr,
	
	// Para ler a memoria
	output reg [7:0] rd_data,
	input      [ADDR_LEN-1:0] rd_addr
);
	// SIZE gavetas de 8 bits
	reg [7:0] buffer[SIZE-1:0]; 

	initial begin
		buffer[0]=8'd10; // Gaveta 0 começa com 10 e a gaveta 1 com 20
		buffer[1]=8'd20;
	end

	//escrita e a leitura são síncronas porque estão no always com o clock
	always @(posedge clk) begin
		if(wr_enable) begin
			buffer[wr_addr] <= wr_data; 
		end
		rd_data<=buffer[rd_addr];    
	end

endmodule 
