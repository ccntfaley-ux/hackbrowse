require "shoes"

size = 1
winmax = 0
opentype = nil
dir = File.read("passthrough-sub")
Shoes.app width: 500, height: 400, resizable: false do
      
      @selected = nil
      @container = stack( width: 1.0, height: 400, scroll: true) do
          @papercrease = rect( left: 260, top: 0, width: 5, height: 12, fill: grey)
          @varrect = rect( left: 250, top: 0, width: 20, height: 12, fill: brown)
          
        button "Open", left: 275, top: 1 do
          if @opentype == "d"
            dir = "#{dir.chomp}#{@selected.chomp}/"
            File.write("passthrough-sub", dir)
            File.write("passthrough", "changedir")
            sleep 0.05
            File.write("passthrough", "list")
            sleep 0.05
            @filesnstuff.clear
            draw
          end
        end
        button "Delete", left: 275, top: 50 do
          dirr = "#{dir.chomp}#{@selected.chomp}"
            File.write("operations", dirr)
            sleep 0.05
            File.write("passthrough", "delete")
            sleep 0.05
            
            File.write("passthrough", "changedir")
            sleep 0.05
            File.write("passthrough", "list")
            sleep 0.05
            @filesnstuff.clear
            draw
        end
        button "Refresh", left: 275, top: 100 do
          @filesnstuff.clear
          draw
          
        end
        button "Copy", left: 275, top: 150 do
        end
        button "Paste", left: 275, top: 200 do
        end
        button "Edit", left: 275, top: 250 do
        end
        @filesnstuff = stack width: 240
        
        
      def draw
        file=File.open("contents")
        filetype = File.open("contentstype")
        @winmax = 0
        
        @filesnstuff.append do
          
          @push = button "Flip page", width: (100), height: 25 do
            @selected = ".."
            @filesnstuff.clear
            @opentype = "d"
            draw
          end
          file.zip(filetype) do |line, tline|;
        
              @winmax += 44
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
              if line == @selected
                selector = stack width: (200), height:25 do
                  background black, curve: 6
                  para "Selected", stroke: white, align: "center"
                end
                selector.click do
                  @selected = nil
                  @filesnstuff.clear
                  @opentype = nil
                  draw
                end
              else
                @push = button line, width: (200), height: 25 do
                  @selected = line
                  @filesnstuff.clear
                  @opentype = tline[0]
                  draw
                end
              end
            
          
        

        
          end
          
          @papercrease.height = @winmax + 500
          @varrect.height = @winmax
        
        end
        
      end
      draw
        
        
        end
        

        
      end
      
       
        
          
      
      
      
    
    
    
        

  


# -=regular p = pipe c =character device b = socket d = dir l = link