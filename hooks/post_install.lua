--- Performs additional setup after installation
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#postinstall-hook
--- @param ctx {rootPath: string, runtimeVersion: string, sdkInfo: table} Context
function PLUGIN:PostInstall(ctx)
    local sdkInfo = ctx.sdkInfo[PLUGIN.name]
    local target_dir = sdkInfo.path
    local os_type = RUNTIME.osType:lower()
    local is_win = (os_type == "windows")

    if is_win then
        local cmd = string.format(
            'powershell -NoProfile -Command "'
                .. "$dest = '%s'; "
                .. "$exe = Get-ChildItem -LiteralPath $dest -Filter 'qdrant.exe' -Recurse | Select-Object -First 1; "
                .. 'if ($exe -and $exe.DirectoryName -ne $dest) { Move-Item -LiteralPath $exe.FullName -Destination (Join-Path $dest "qdrant.exe") -Force };'
                .. '"',
            target_dir
        )
        local code = os.execute(cmd)
        if code ~= 0 and code ~= true then
            error("[qdrant] Failed to finalize Windows binary in " .. target_dir)
        end
    else
        local cmd = string.format(
            'set -e; cd "%s"; '
                .. 'if [ ! -f "./qdrant" ]; then '
                .. '  FOUND=$(find . -maxdepth 3 -type f -name "qdrant" | head -n 1); '
                .. '  if [ -n "$FOUND" ]; then mv "$FOUND" ./qdrant; fi; '
                .. 'fi; '
                .. 'chmod +x ./qdrant',
            target_dir
        )
        local code = os.execute(cmd)
        if code ~= 0 and code ~= true then
            error("[qdrant] Failed to finalize POSIX binary in " .. target_dir)
        end
    end
end