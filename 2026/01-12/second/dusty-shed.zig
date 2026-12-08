const std = @import("std");

const Value = struct {
    id: u16,
    frequency: u16,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const file = try std.Io.Dir.cwd().openFile(
        io,
        "input.txt",
        .{},
    );
    defer file.close(io);

    var buffer: [4096]u8 = undefined;
    var file_reader = file.reader(io, &buffer);

    const reader = &file_reader.interface;

    var values: [1024]Value = @splat(.{
        .id = 0,
        .frequency = 0,
    });

    while (try reader.takeDelimiter('\n')) |line| {
        const number = try std.fmt.parseInt(u16, line, 10);
        values[number].id = number;
        values[number].frequency += 1;
    }

    for (values, 0..) |_, i| {
        if (values[i].id == 0) {
            values[i].frequency = 5000;
        }
    }

    std.mem.sort(Value, &values, {}, struct {
        fn lessThan(_: void, a: Value, b: Value) bool {
            return a.frequency < b.frequency;
        }
    }.lessThan);

    const result = @as(u64, values[0].id) * @as(u64, values[1].id) * @as(u64, values[2].id);
    std.debug.print("{d}\n", .{result});
}
