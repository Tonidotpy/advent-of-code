const std = @import("std");

pub fn main() !void {
    const path = "input.txt";
    var file = try std.fs.cwd().openFile(path, .{});
    defer file.close();

    var bufReader = std.io.bufferedReader(file.reader());
    var in = bufReader.reader();

    var buf: [1024]u8 = undefined;
    var dial: i32 = 50;
    var zeros: u32 = 0;
    while (try in.readUntilDelimiterOrEof(&buf, '\n')) |line| {
        const dir = line[0];
        const amount = try std.fmt.parseInt(u32, line[1..], 10);

        // Get number of full turns
        const turns = amount / 100;
        zeros += turns;

        const modAmount = amount % 100;
        if (modAmount > 0) {
            switch (dir) {
                'L' => {
                    const prevDial = dial;
                    dial -= @intCast(modAmount);
                    if (prevDial > 0 and dial <= 0) zeros += 1;
                    if (dial < 0) dial += 100;
                },
                'R' => {
                    dial += @intCast(modAmount);
                    if (dial >= 100) {
                        zeros += 1;
                        dial -= 100;
                    }
                },
                else => unreachable,
            }
        }
    }

    // Print result
    const stdout = std.io.getStdOut().writer();
    try stdout.print("{d}\n", .{zeros});
}
