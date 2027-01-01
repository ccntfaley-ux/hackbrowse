use fmt;
use fs;
use io;
use os;
use strings;
let dirt: str = "";
let dir: str = "";
let toggle = 0;
let toggle2 = 0;
let deltoggle = 0;
let copy: str = "";
let paste: str = "";
let cpytoggle = 0;
let psttoggle = 0;
fn tick() void = {
	let file = os::open("passthrough")!;
	defer io::close(file)!;
   
    
	let data = io::drain(file)!;
	defer free(data);

	let text = strings::trim(strings::fromutf8(data)!);

	

	if (text == "list" && toggle == 0) {
        const writefile = os::create("contents", fs::mode::USER_RW)!;
		const writefileo = os::create("contentstype", fs::mode::USER_RW)!;
       
    
		defer io::close(writefileo)!;
        defer io::close(writefile)!;
		let iter = os::iter(dir)!;
		defer fs::finish(iter);

		for (const entry => fs::next(iter)!) {
			if (entry.name == "." || entry.name == "..") {
				continue;
			};
			
			fmt::fprintln(writefile, entry.name)!;
			fmt::fprintln(writefileo, fs::mode_str(entry.ftype))!;
			
            
		};
        toggle = 1;
		deltoggle = 0;
	};

	if (text == "changedir") {
		let subfile = os::open("passthrough-sub")!;
		defer io::close(subfile)!;

		let subdata = io::drain(subfile)!;
		defer free(subdata);

		let subtext = strings::trim(strings::fromutf8(subdata)!);

		free(dir);
		dir = strings::dup(subtext);
		fmt::println(dir)!;
        toggle = 0;
		deltoggle = 0;
		cpytoggle = 0;
		psttoggle = 0;
	};
	if (text == "delete" && deltoggle == 0) {
		let subfile = os::open("operations")!;
		defer io::close(subfile)!;

		let subdata = io::drain(subfile)!;
		defer free(subdata);

		let subtext = strings::trim(strings::fromutf8(subdata)!);
		
		free(dirt);
		deltoggle = 1;
		dirt = strings::dup(subtext);
		let dirn = os::stat(dirt)!;
		
		if (fs::isdir(dirn.mode)) {
			os::rmdirall(dirt)!;
		} else {
			os::remove(dirt)!;
		};
		
        
	};
	if (text == "cpy" && cpytoggle == 0) {
		let subfile = os::open("passthrough-sub")!;
		defer io::close(subfile)!;

		let subdata = io::drain(subfile)!;
		defer free(subdata);

		let subtext = strings::trim(strings::fromutf8(subdata)!);
		
		free(copy);
		
		copy = strings::dup(subtext);
		cpytoggle = 1;
        
		};
	if (text == "pst" && psttoggle == 0) {
		let subfile = os::open("passthrough-sub")!;
		defer io::close(subfile)!;

		let subdata = io::drain(subfile)!;
		defer free(subdata);

		let subtext = strings::trim(strings::fromutf8(subdata)!);
		
		free(paste);
		
		paste = strings::dup(subtext);
		let psthand = os::create(paste, fs::mode::USER_RW)!;
		defer io::close(psthand)!;
		let cpyhand = os::open(copy)!;
		defer io::close(cpyhand)!;
		io::copy(psthand, cpyhand)!;
		psttoggle = 1;
        
		};
		
        
	};


export fn main() void = {
    
    
	dir = strings::dup("/");
	defer free(dir);

	for (true) {
		tick();
	};
};
