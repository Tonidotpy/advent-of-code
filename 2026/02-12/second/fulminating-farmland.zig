const std = @import("std");

fn waypoint_char_to_index(waypoint: u8) u32 {
    return switch (waypoint) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => 6,
    };
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;

    const content = try std.Io.Dir.cwd().readFileAlloc(io, "input.txt", allocator, .limited(1024 * 16));
    defer allocator.free(content);

    var result: u32 = 0;
    const waypoint_type_count: u32 = 6;

    var frequency: [waypoint_type_count]u32 = @splat(0);

    for (content) |waypoint| {
        const next_waypoint = waypoint_char_to_index(waypoint);
        if (next_waypoint < waypoint_type_count) {
            frequency[next_waypoint] += 1;
        }
    }

    var length = content.len - 1;
    var current_waypoint: u32 = 0;
    var next_waypoint: u32 = 0;
    while (length > 0) {
        if (frequency[next_waypoint] > 0) {
            const distance: u32 = if (next_waypoint <= current_waypoint) (waypoint_type_count + next_waypoint) - current_waypoint else next_waypoint - current_waypoint;
            const loops: u32 = (frequency[next_waypoint] - 1) * waypoint_type_count;
            result += loops + distance;

            length -= frequency[next_waypoint];
            frequency[next_waypoint] = 0;
            current_waypoint = next_waypoint;
        } else {
            if (next_waypoint == 0) {
                next_waypoint = waypoint_type_count;
            }
            next_waypoint -= 1;
        }
    }

    std.debug.print("{d}\n", .{result});
}
