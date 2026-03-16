export type ItemState = "Selected" | "Deselected" | "Viewing"
export type Events = "selected" | "deselected" | "toggled" |"viewingStarted" | "viewingEnded"
export type Alignment = "Left" | "Center" | "Right"

export type Icon = {
	Active: number | string,
	Inactive: number | string,
}

export type Item = {
	-- Visuals
	Icon: number | string | Icon,
	Label: string?,
	Tooltip: string?,
	Badge: (number | string)?,

	-- State
	Visible: boolean?,
	Enabled: boolean?,
	IsToggle: boolean?,

	-- Properties
	Order: number?,
	KeyCode: Enum.KeyCode?,

	-- Nested Items (for dropdowns)
	Children: { [string]: Item }?,  

    -- Events
    OnDeselected: (() -> ())?,
    OnSelect: (() -> ())?, 
    OnViewing: (() -> ())?,
}

export type List = {
    -- Properties
    Alignment: Alignment?,
    Items: { [string]: Item },
    Order: number?,
}

return {}
