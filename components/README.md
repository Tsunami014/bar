# Special components
The only components to not follow the below information are;
- `Cmds.qml` - A collection of convenient shell commands and processes for them to avoid writing them multiple times in the layout code
- `Btns.qml` - A collection of convenient `CmdBtn`s (some of which use commands from `Cmds.qml`)

# Regular components
Each component is the following:
```qml
pragma Singleton
import Quickshell

Singleton { id: root
// -- API --
    property string ico: "I" // Optional, but heavily recommended. A single character
    property color col: ... // If unspecified, the layout must provide this
    function open() { ... } // Used e.g. as chip onclick (include a button as well if using this)

    property var info: ... // Optional, but heavily recommended. If unspecified, the layout must provide this. See below for what this is.

    // If can be a slider, must have these
    property int value // 0-100
    property string fullval // This should contain the value but with extra characters if needed for context, for example "33%". This can and should be used even when this is not a slider.
    property bool ready // false before value gets populated
    function set(pct) { ... } // Optional, ran every time the user moves the slider (if not used, slider will not be movable)


// -- Public --
    ... (An optional section containing various useful component-specific variables)


// -- Internals --
    ... (Contains things other files should not touch)
}
```

## The `info` property
This is the default (as with everything, can be overridden in the object that uses it) popup contents that will be used.
This is a list of values, each one being a dictionary with a `type` and probably other keys.

Fullwidth means it will expand to be as long as the longest item.

Possible types are:
- `hr`: A horizontal rule. No keys.
- `sep`: A small gap. No keys.
- `section`: A titled divider. Keys:
    - `conts` - The title
- `text`: Just plain text. Keys:
    - `conts` - The text contents
    - `bold` (optional) - Whether to bold the text or leave it as unbold
    - `centre` (optional) - Whether to centre the label or not (default no)
- `double`: 2 pieces of text, one on the left and one on the right. Fullwidth. Keys:
    - `left` - The text contents on the left
    - `right` - The text contents on the right
    - `leftbold` (optional) - Whether to bold the left text or not (default no)
    - `rightbold` (optional) - Whether to bold the right text or not (default yes)
- `swtch`: A switch, with a (bold) label. Fullwidth. Keys:
    - `conts` - The label's contents
    - `checked` - A dynamic bool which mirrors the state of the switch
    - `pressed` (optional) - A function called when the switch is pressed (if not included, switch is read-only)
    - `centre` (optional) - Whether to centre the label or not (default yes)
- `button`: A pressable button. Fullwidth. Keys:
    - `conts` - The text contents
    - `pressed` - A function called when the button is pressed
    - `lit` (optional) - If true, will be a "filled" button (default no)
- `custom`: A custom QML object. Fullwidth. Keys:
    - `file` - The file of the object to load
