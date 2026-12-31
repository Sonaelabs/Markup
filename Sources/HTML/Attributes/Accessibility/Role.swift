//
// Copyright © 2026 Sonae Labs.
// Released under the MIT License.
//

extension ARIA {

	/// A type representing the purpose of an element for assistive technologies.
	public enum Role: String, Sendable {

		/// Specifies important, and usually time-sensitive, information.
		case alert

		/// Specifies a dialog that interrupts the user with an urgent message and expects a response.
		case alertdialog

		/// Specifies a button.
		case button

		/// Specifies a control that can be checked, unchecked or mixed.
		case checkbox

		/// Specifies a cell that labels a column of a table or grid.
		case columnheader

		/// Specifies an input that controls a popup, such as a listbox, to help the user choose a value.
		case combobox

		/// Specifies a window that opens above the page and asks for input or shows information.
		case dialog

		/// Specifies a table of cells that the user can move through with the arrow keys.
		case grid

		/// Specifies a cell in a row of a grid.
		case gridcell

		/// Specifies a button/control cluster.
		case group

		/// Specifies content that is perceived as a single image, such as several graphics that belong together.
		case img

		/// Specifies a reference that takes the user to another page or place.
		case link

		/// Specifies a list.
		case list

		/// Specifies a list from which the user can select one or more options.
		case listbox

		/// Specifies a single item in a list.
		case listitem

		/// Specifies a list of actions or functions that the user can invoke, like in a desktop app.
		case menu

		/// Specifies an action in a menu.
		case menuitem

		/// Specifies a menu item that can be checked and unchecked.
		case menuitemcheckbox

		/// Specifies a menu item of which only one in its group can be checked at a time.
		case menuitemradio

		/// Specifies a landmark with links for navigating the site or page.
		case navigation

		/// Specifies no role, which removes the element's own meaning. Equivalent to `presentation`.
		case none

		/// Specifies a selectable choice in a listbox.
		case option

		/// Specifies a presentation.
		case presentation

		/// Specifies the progress of a task that takes a while.
		case progressbar

		/// Specifies a choice of which only one in its radio group can be checked at a time.
		case radio

		/// Specifies a radio group.
		case radiogroup

		/// Specifies a labelled landmark for content important enough to navigate to directly.
		case region

		/// Specifies a row of cells in a table or grid.
		case row

		/// Specifies a group of rows in a table or grid, such as its header or body.
		case rowgroup

		/// Specifies a cell that labels a row of a table or grid.
		case rowheader

		/// Specifies a landmark with the controls for searching the site or page.
		case search

		/// Specifies a divider between sections of content or groups of menu items.
		case separator

		/// Specifies an input with which the user selects a value from a range.
		case slider

		/// Specifies a status.
		case status

		/// Specifies a switch.
		case `switch`

		/// Specifies a control in a tab list that shows its tab panel.
		case tab

		/// Specifies a set of tabs that switch between tab panels.
		case tablist

		/// Specifies the content that belongs to a tab.
		case tabpanel

		/// Specifies a short description that appears when an element is hovered or focused.
		case tooltip
	}
}
