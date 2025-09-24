const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const linkage = b.option(std.builtin.LinkMode, "linkage", "Link mode for a foo_bar library") orelse .static;

    const lib_mod = b.addModule("zig_add_one", .{ .root_source_file = b.path("src/root.zig"), .target = target, .optimize = optimize, .pic = true });

    const lib = b.addLibrary(.{ .linkage = linkage, .name = "zig_add_one", .root_module = lib_mod, .version = .{ .major = 0, .minor = 0, .patch = 1 } });
    b.installArtifact(lib);

    const lib_unit_tests = b.addTest(.{
        .root_module = lib_mod,
    });

    const run_lib_unit_tests = b.addRunArtifact(lib_unit_tests);

    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_lib_unit_tests.step);
}
