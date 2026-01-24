module top();
integer file_handle;
reg[10*8:1]line;
integer count;
initial begin
	file_handle=$fopen("sample.txt","r");
	count=0;
	while($fgets(line,file_handle))begin
		if(count%2==0)$display("even number line read=%s",line);
		count=count+1;
		//$fdisplay(file_handle,"Sample message#1");
		//$fdisplay(file_handle,"Sample message#2");
	end
	$fclose(file_handle);

end
endmodule 
