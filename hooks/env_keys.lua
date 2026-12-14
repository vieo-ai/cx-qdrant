--- Exports environment variables and path adjustments for Mise
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#envkeys-hook
--- @param ctx {path: string, version: string} Context
function PLUGIN:EnvKeys(ctx)
    local mainPath = ctx.path
    local os_type = RUNTIME.osType:lower()
    local sep = os_type == "windows" and "\\" or "/"
    local clause_data = os.getenv("CLAUSE_DATA_DIR") or ""

    local base_data = (clause_data ~= "") and (clause_data .. sep .. "qdrant") or (mainPath .. sep .. "data")

    return {
        { key = "PATH", value = mainPath },
        { key = "QDRANT_HOME", value = mainPath },
        { key = "QDRANT__STORAGE__STORAGE_PATH", value = base_data .. sep .. "storage" },
        { key = "QDRANT__STORAGE__SNAPSHOTS_PATH", value = base_data .. sep .. "snapshots" },
        { key = "QDRANT__SERVICE__HOST", value = "127.0.0.1" },
        { key = "QDRANT__SERVICE__HTTP_PORT", value = "6333" },
        { key = "QDRANT__SERVICE__GRPC_PORT", value = "6334" },
        { key = "QDRANT__TELEMETRY_DISABLED", value = "true" },
    }
end