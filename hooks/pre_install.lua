--- Prepares the download package before installation
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#preinstall-hook
--- @param ctx {version: string, runtimeVersion: string} Context
function PLUGIN:PreInstall(ctx)
    local ver = tostring(ctx.version):gsub("^v", "")
    local os_type = RUNTIME.osType:lower()
    local is_arm = (RUNTIME.archType == "arm64")
    local filename

    if os_type == "windows" then
        filename = "qdrant-x86_64-pc-windows-msvc.zip"
    elseif os_type == "darwin" then
        filename = is_arm and "qdrant-aarch64-apple-darwin.tar.gz" or "qdrant-x86_64-apple-darwin.tar.gz"
    else
        filename = is_arm and "qdrant-aarch64-unknown-linux-musl.tar.gz" or "qdrant-x86_64-unknown-linux-musl.tar.gz"
    end

    return {
        version = ver,
        url = string.format("https://github.com/qdrant/qdrant/releases/download/v%s/%s", ver, filename),
        note = string.format("Fetching Qdrant (%s)...", ver),
    }
end