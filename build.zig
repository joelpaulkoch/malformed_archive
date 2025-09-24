const std = @import("std");

// Although this function looks imperative, note that its job is to
// declaratively construct a build graph that will be executed by an external
// runner.
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});

    const optimize = b.standardOptimizeOption(.{});

    const lib_mod = b.createModule(.{ .root_source_file = null, .target = target, .optimize = optimize, .link_libc = true, .pic = true });

    const lib = b.addLibrary(.{ .linkage = .dynamic, .name = "c_add_one", .root_module = lib_mod, .version = .{ .major = 0, .minor = 0, .patch = 1 } });
    lib.linker_allow_shlib_undefined = true;

    lib.root_module.addCSourceFile(.{ .file = b.path("c_src/add_one.c"), .flags = &.{ "-fPIC", "-std=c99" } });

    const zig_add_one = b.dependency("zig_add_one", .{ .target = target, .optimize = optimize, .linkage = .static });

    lib.root_module.linkLibrary(zig_add_one.artifact("zig_add_one"));

    b.installArtifact(lib);
}
