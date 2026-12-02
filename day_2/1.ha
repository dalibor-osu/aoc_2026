use fmt;
use os;
use io;
use fs;

export fn main() void = {
	const path = "input.txt";
	let buffer: [4000]u8 = [0...];
	const file = match (os::open(path)) {
	case let file: io::file =>
		yield file;
	case let err: fs::error =>
		fmt::fatalf("Error opening {}: {}", path, fs::strerror(err));
	};
	defer io::close(file)!;
	let bytesRead = io::read(file, buffer);

	const loop: []u8 = ['r', 'o', 'y', 'g', 'b', 'v'];
	let pos = 0;
	let distance = 0;
	for (let instruction .. buffer) {
		if (instruction == 0 || instruction == 10) {
			break;
		};

		if (instruction == loop[pos]) {
			distance += 6;
			continue;
		};

		for (instruction != loop[pos]) {
			pos += 1;
			distance += 1;
			if (pos > 5) {
				pos = 0;
			};
		};
	};

	fmt::println(distance)!;
};

