const std = @import("std");

fn waypoint_char_to_index(waypoint: u8) i32 {
    return switch (waypoint) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => -1,
    };
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;

    const content = try std.Io.Dir.cwd().readFileAlloc(io, "input.txt", allocator, .limited(1024 * 16));
    defer allocator.free(content);

    var result: i32 = 0;
    var current_waypoint: i32 = 0;
    const waypoint_type_count: i32 = 6;
    for (content) |waypoint| {
        const next_waypoint = waypoint_char_to_index(waypoint);
        if (next_waypoint >= 0) {
            var distance = next_waypoint - current_waypoint;
            if (distance <= 0) {
                distance += waypoint_type_count;
            }
            result += distance;
            current_waypoint = next_waypoint;
        }
    }

    std.debug.print("{d}\n", .{result});
}
