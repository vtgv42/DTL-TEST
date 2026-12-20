-- DTLHub loader
-- Repo must contain: DTLHub_source_no_anhdomixi.luau (and DTLHub_ui_lib.luau next to it)

-- DTL branding only (recommended): the encrypted anhdomixi UI is not loaded
loadstring(game:HttpGet("https://raw.githubusercontent.com/LongDo8593/LongD-Hub/refs/heads/main/DTLHub_source_no_anhdomixi.luau"))()

-- Full version (keeps the encrypted anhdomixi UI, which still shows the old BLACK HUB window/logo):
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/LongDo8593/LongD-Hub/refs/heads/main/DTLHub_source.luau"))()
