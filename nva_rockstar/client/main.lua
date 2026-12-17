local Pos = Config.MenuPosition or 'right'
local MainMenu = NvaUI.Menu('ROCKSTAR EDITOR', 'Clip Recording & Replay Tools', { position = Pos })
local ConfirmMenu = NvaUI.Menu('LAUNCH EDITOR', 'This will disconnect you from the server', { position = Pos })

local LastRecordingState = nil
local WatcherActive = false

local function StartLiveWatcher()
    if WatcherActive then return end
    WatcherActive = true

    CreateThread(function()
        while NvaUI.IsOpen() do
            local current = IsRecording()
            if current ~= LastRecordingState then
                LastRecordingState = current
                MainMenu.onOpen()
                NvaUI.Refresh(MainMenu)
            end
            Wait(250)
        end
        WatcherActive = false
        LastRecordingState = nil
    end)
end

ConfirmMenu:Button('~g~Yes, Open Rockstar Editor', {
    description = 'Disconnect from the current session and launch the Rockstar Editor.',
    rightLabel = 'LAUNCH',
}, function()
    NvaUI.Close()
    if IsRecording() then
        StopRecordingAndSaveClip()
    end
    NetworkSessionLeaveSinglePlayer()
    ActivateRockstarEditor()
end)

ConfirmMenu:Button('Cancel', {
    description = 'Stay connected and return to the recorder menu.',
    rightLabel = 'BACK',
}, function()
    NvaUI.Back()
end)

MainMenu.onOpen = function()
    MainMenu:Clear()
    local recording = IsRecording()
    LastRecordingState = recording

    if not recording then
        MainMenu:Button('~g~Start Recording', {
            description = 'Begin capturing gameplay footage for the Rockstar Editor.',
            rightLabel = 'REC',
        }, function()
            StartRecording(1)
            NvaUI.Notify({
                title = 'Rockstar Editor',
                tag = 'RECORDING',
                type = 'success',
                message = 'Clip recording started.',
            })
        end)

        MainMenu:Button('Start Action Replay', {
            description = 'Enable continuous action replay buffer recording.',
            rightLabel = 'REPLAY',
        }, function()
            StartRecording(0)
            NvaUI.Notify({
                title = 'Rockstar Editor',
                tag = 'REPLAY',
                type = 'info',
                message = 'Action replay buffer started.',
            })
        end)
    else
        MainMenu:Button('~b~Stop & Save Clip', {
            description = 'Finish recording and save the clip to your Rockstar Editor gallery.',
            rightLabel = 'SAVE',
        }, function()
            StopRecordingAndSaveClip()
            NvaUI.Notify({
                title = 'Rockstar Editor',
                tag = 'SAVED',
                type = 'success',
                message = 'Clip saved to Rockstar Editor.',
            })
        end)

        MainMenu:Button('~r~Stop & Discard Clip', {
            description = 'Cancel the active recording without saving.',
            rightLabel = 'DISCARD',
        }, function()
            StopRecordingAndDiscardClip()
            NvaUI.Notify({
                title = 'Rockstar Editor',
                tag = 'DISCARDED',
                type = 'warning',
                message = 'Active recording discarded.',
            })
        end)
    end

    if Config.ConfirmBeforeEditor then
        MainMenu:Submenu('Open Rockstar Editor', {
            description = 'Leave the server and open the Rockstar Editor to edit saved clips.',
            rightLabel = 'EDITOR',
        }, ConfirmMenu)
    else
        MainMenu:Button('Open Rockstar Editor', {
            description = 'Leave the server and open the Rockstar Editor to edit saved clips.',
            rightLabel = 'EDITOR',
        }, function()
            NvaUI.Close()
            if IsRecording() then
                StopRecordingAndSaveClip()
            end
            NetworkSessionLeaveSinglePlayer()
            ActivateRockstarEditor()
        end)
    end

    StartLiveWatcher()
end

RegisterCommand(Config.Command or 'rockstar', function()
    NvaUI.Toggle(MainMenu)
end, false)
