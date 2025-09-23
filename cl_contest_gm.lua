local PLUGIN = PLUGIN

local PANEL = {}

function PANEL:Init()
    self:SetSize(420, 360)
    self:Center()
    self:SetTitle("GM Contested Roll")
    self:MakePopup()

    self.stat = nil
    self.value = 5
    self.grade = 1
    self.bonus = 0
    self.target = nil

    -- Target
    self.targetBox = self:Add("DComboBox")
    self.targetBox:Dock(TOP)
    self.targetBox:SetTall(30)
    self.targetBox:SetValue("Select Target Player")
    for _, ply in ipairs(player.GetAll()) do
        if ply ~= LocalPlayer() then
            self.targetBox:AddChoice(ply:Nick(), ply)
        end
    end
    self.targetBox.OnSelect = function(_, _, _, data)
        self.target = data
    end

    -- Stat name
    self.statBox = self:Add("DComboBox")
    self.statBox:Dock(TOP)
    self.statBox:SetTall(30)
    self.statBox:SetValue("Select Stat")
    for _, stat in ipairs(PLUGIN.veritasStats) do
        self.statBox:AddChoice(stat:upper(), stat)
    end
    self.statBox.OnSelect = function(_, _, _, data)
        self.stat = data
    end

    -- Attacker stat value
    self.valueEntry = self:Add("DNumberWang")
    self.valueEntry:Dock(TOP)
    self.valueEntry:SetTall(30)
    self.valueEntry:SetMin(0)
    self.valueEntry:SetMax(100)
    self.valueEntry:SetValue(5)
    self.valueEntry:SetTooltip("GM's stat value used in roll")
    
    -- Attacker grade
    self.gradeEntry = self:Add("DNumberWang")
    self.gradeEntry:Dock(TOP)
    self.gradeEntry:SetTall(30)
    self.gradeEntry:SetMin(1)
    self.gradeEntry:SetMax(10)
    self.gradeEntry:SetValue(1)
    self.gradeEntry:SetTooltip("GM's grade for this stat")

    -- Bonus
    self.bonusEntry = self:Add("DNumberWang")
    self.bonusEntry:Dock(TOP)
    self.bonusEntry:SetTall(30)
    self.bonusEntry:SetMin(-100)
    self.bonusEntry:SetMax(100)
    self.bonusEntry:SetValue(0)
    self.bonusEntry:SetTooltip("Bonus to GM's roll (positive or negative)")

    -- Submit
    local submit = self:Add("DButton")
    submit:Dock(BOTTOM)
    submit:SetTall(40)
    submit:SetText("Start Contest Roll")
    submit.DoClick = function()
        self:Submit()
    end
end

function PANEL:Submit()
    if not self.target or not IsValid(self.target) then
        LocalPlayer():Notify("Select a valid target.")
        return
    end
    if not self.stat then
        LocalPlayer():Notify("Select a stat.")
        return
    end

    local val = tonumber(self.valueEntry:GetValue()) or 5
    local grade = tonumber(self.gradeEntry:GetValue()) or 1
    local bonus = tonumber(self.bonusEntry:GetValue()) or 0

    -- Send GMContestedRoll command through console
    RunConsoleCommand("ix", "GMContestedRoll", self.target:Name(), self.stat, val, bonus, grade)

    self:Close()
end

vgui.Register("ixVeritasContestGM", PANEL, "DFrame")
