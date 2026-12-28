require "shoes"

file=File.open("contents")
filetype = File.open("contentstype")
winmax = 0
Shoes.app width: 500, height: 400 do
      @container = stack( width: 1.0, height: 400, scroll: true) do
          @varrect = rect( left: 250, top: 0, width: 20, height: 12, fill: red)
      button "Open", left: 275 do
        end
        button "delete", left: 275, top: 50 do
        end
        button "refresh", left: 275, top: 100 do
        end
      

     

      file.zip(filetype) do |line, tline|;
      
          winmax += 44
          if tline[0] == "-"
            @note = para "File"
          elsif tline[0] == "d"
            @note = para "Directory"
          elsif tline[0] == "l"
            @note = para "Link"
          elsif tline[0] == "p"
            @note = para "Pipe"
          elsif tline[0] == "c"
            @note = para "Character device"
          end
        
        @push = button line, width: 200, height: 25 do
          selected = line
        end
        

        
        end
        
       
        animate(5) do |framefarm|
          @varrect.height = winmax
          @container.height = @varrect.height if @varrect.height > @container.height
          
      
      
     
    
    
    
        end

  end
end

# -=regular p = pipe c =character device b = socket d = dir l = link