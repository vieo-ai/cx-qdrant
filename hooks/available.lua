--- Query available versions from GitHub releases for qdrant/qdrant
--- Documentation: https://mise.jdx.dev/tool-plugin-development.html#available-hook
function PLUGIN:Available(ctx)
    local http = require("http")
    local json = require("json")

    local headers = {
        ["User-Agent"] = "mise-cx-qdrant-plugin",
    }
    local token = os.getenv("GITHUB_TOKEN") or os.getenv("GH_TOKEN")
    if token and token ~= "" then
        headers["Authorization"] = "Bearer " .. token
    end

    local resp, err = http.get({
        url = "https://api.github.com/repos/qdrant/qdrant/releases?per_page=30",
        headers = headers,
    })
    if err ~= nil then
        error("Failed to fetch Qdrant releases: " .. tostring(err))
    end
    if resp.status_code ~= 200 then
        error("GitHub API returned status " .. tostring(resp.status_code))
    end

    local releases = json.decode(resp.body)
    local versions = {}
    for _, release in ipairs(releases) do
        if not release.draft and not release.prerelease then
            local ver = tostring(release.tag_name):gsub("^v", "")
            if ver:match("^%d+%.%d+%.%d+$") then
                table.insert(versions, { version = ver })
            end
        end
    end

    return versions
end