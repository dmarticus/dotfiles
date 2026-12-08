#!/usr/bin/swift
import AppKit
import UniformTypeIdentifiers

// Finder can assign different types to the same extension on different Macs.
let extensions = """
c h cc cpp cxx hh hpp hxx m mm swift rs go zig java kt kts scala cs fs fsx
py pyi rb erb php pl pm lua r jl ex exs erl hrl hs ml mli clj cljs lisp scm
sh bash zsh fish ps1 awk sed
js mjs cjs jsx ts mts cts tsx vue svelte astro css scss sass less
json jsonc json5 ndjson yaml yml toml xml ini cfg conf properties env
sql graphql gql proto tf tfvars hcl nix cmake mk gradle bazel bzl
md markdown mdx rst adoc txt diff patch
""".split(whereSeparator: { $0.isWhitespace })
let filenames = extensions.map { "sample.\($0)" } + ["Makefile", "Dockerfile", "Gemfile", "Rakefile"]

func applyDefaults() async throws -> Bool {
    let workspace = NSWorkspace.shared
    guard let zed = workspace.urlForApplication(withBundleIdentifier: "dev.zed.Zed") else {
        fputs("Install Zed before setting file associations.\n", stderr)
        return false
    }

    let samples = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: samples, withIntermediateDirectories: false)
    defer { try? FileManager.default.removeItem(at: samples) }

    var succeeded = true
    var verified = 0
    for name in filenames {
        let file = samples.appendingPathComponent(name)
        try Data("\n".utf8).write(to: file)
        let type = try file.resourceValues(forKeys: [.contentTypeKey]).contentType
        // macOS groups HTML with the default browser's HTTP and HTTPS handlers.
        guard let type, !type.conforms(to: .html),
              type.conforms(to: .text) || (type.isDynamic && !file.pathExtension.isEmpty) else {
            print("Skipped \(name) (Finder type \(type?.identifier ?? "unknown")).")
            continue
        }
        do {
            if workspace.urlForApplication(toOpen: file) != zed {
                if type.isDynamic {
                    // Finder uses extension-based associations for unregistered formats.
                    try await workspace.setDefaultApplication(at: zed, toOpenContentTypeOfFileAt: file)
                } else {
                    try await workspace.setDefaultApplication(at: zed, toOpen: type)
                }
            }
            let handler = workspace.urlForApplication(toOpen: file)
            if handler == zed {
                verified += 1
            } else {
                // Finder can prefer another app for an extension even when Zed owns its type.
                print("Finder kept \(handler?.lastPathComponent ?? "no app") for \(name) (\(type.identifier)).")
                if workspace.urlForApplication(toOpen: type) != zed { succeeded = false }
            }
        } catch {
            fputs("Could not set Zed for \(name): \(error.localizedDescription)\n", stderr)
            succeeded = false
        }
    }
    print("Verified that \(verified) of \(filenames.count) sample filenames open in Zed.")
    return succeeded
}

do {
    if try await !applyDefaults() { exit(1) }
} catch {
    fputs("Could not check file associations: \(error.localizedDescription)\n", stderr)
    exit(1)
}
