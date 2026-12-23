require "shoes"

file=File.open("contents")
filetype = File.open("contentstype")

Shoes.app { 
  stack {
    

     

      file.zip(filetype) do |line, tline|;
      @push = button line
        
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
        
      
      
     
    end
    
    
    

  }
}

# -=regular p = pipe c =character device b = socket d = dir l = link