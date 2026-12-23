use fmt;
use fs;
use io;
use os;
use strings;

let dir: str = "";
let toggle = 0;
let toggle2 = 0;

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
	};
};

export fn main() void = {
    
    
	dir = strings::dup("/");
	defer free(dir);

	for (true) {
		tick();
	};
};
