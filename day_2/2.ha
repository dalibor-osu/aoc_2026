use fmt;
use os;
use io;
use fs;
use strings;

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
	const orderedLoop: [6]u8 = ['r', 'v', 'b', 'g', 'y', 'o'];
	let counts: [6]u64 = [0...];

	let i = 0z;
	for (i < len(orderedLoop); i += 1) {
		const instruction = orderedLoop[i];
		for (let current .. buffer) {
			if (current == 0 || current == 10) {
				break;
			};

			if (current == instruction) counts[i] += 1;
		};
	};

	let finalBuffer: [4000]u8 = [0...];
	let finalBufferIndex = 0;
	i = 0z;
	for (i < len(orderedLoop); i += 1) {
		let j: u64 = 0;
		for (j < counts[i]; j += 1) {
			finalBuffer[finalBufferIndex] = orderedLoop[i];
			finalBufferIndex += 1;
		};
	};


	let pos = 0;
	let distance = 0;
	for (let instruction .. finalBuffer) {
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

