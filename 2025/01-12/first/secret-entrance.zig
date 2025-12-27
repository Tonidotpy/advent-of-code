const std = @import("std");

pub fn main() !void {
    const path = "input.txt";
    var file = try std.fs.cwd().openFile(path, .{});
    defer file.close();

    var bufReader = std.io.bufferedReader(file.reader());
    var in = bufReader.reader();

    var buf: [1024]u8 = undefined;
    var dial: u32 = 50;
    var zeros: u32 = 0;
    while (try in.readUntilDelimiterOrEof(&buf, '\n')) |line| {
        const dir = line[0];
        const amount = try std.fmt.parseInt(u32, line[1..], 10) % 100;

        switch (dir) {
            'L' => dial += 100 - amount,
            'R' => dial += amount,
            else => unreachable,
        }
        dial %= 100;

        if (dial == 0)
            zeros += 1;
    }

    // Print result
    const stdout = std.io.getStdOut().writer();
    try stdout.print("{d}\n", .{zeros});
}
