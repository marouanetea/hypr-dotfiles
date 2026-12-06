pragma Singleton

import QtQuick
import Quickshell.Io
import "../config"

QtObject {
    id: root

    // Assuming value ranges from 0 to 100
    function getHeatMapColor(val) {
        // Define your color stops (Position 0.0 to 1.0, and their corresponding colors)
        let stops = [
            { pos: 0.0, color: Colors.green }, 
            { pos: 0.33, color: Colors.yellow }, 
            { pos: 0.66, color: Colors.orange },
            { pos: 1.0, color: Colors.red }
        ];

        // Normalize value from 0-100 to 0.0-1.0 range
        let t = Math.max(0.0, Math.min(1.0, val / 100.0));

        // Find the lower and upper stops
        let lower = stops[0];
        let upper = stops[stops.length - 1];

        for (let i = 0; i < stops.length - 1; i++) {
            if (t >= stops[i].pos && t <= stops[i+1].pos) {
                lower = stops[i];
                upper = stops[i+1];
                break;
            }
        }

        // Calculate local progress between the two surrounding stops
        let range = upper.pos - lower.pos;
        let localT = range === 0 ? 0 : (t - lower.pos) / range;

        // Linear interpolate (lerp) RGBA channels
        let r = lower.color.r + (upper.color.r - lower.color.r) * localT;
        let g = lower.color.g + (upper.color.g - lower.color.g) * localT;
        let b = lower.color.b + (upper.color.b - lower.color.b) * localT;
        let a = lower.color.a + (upper.color.a - lower.color.a) * localT;

        return Qt.rgba(r, g, b, a);
    }
    
    function overlayColors(base, top, ratio) {
        // 1. Establish the effective alpha of the top layer
        let topAlpha = top.a * ratio;
        
        // 2. Calculate the final output alpha channel
        let outAlpha = topAlpha + base.a * (1 - topAlpha);
        
        // Prevent division by zero if both colors are fully transparent
        if (outAlpha === 0) return Qt.rgba(0, 0, 0, 0);

        // 3. Blend the RGB channels using standard source-over compositing
        let outR = (top.r * topAlpha + base.r * base.a * (1 - topAlpha)) / outAlpha;
        let outG = (top.g * topAlpha + base.g * base.a * (1 - topAlpha)) / outAlpha;
        let outB = (top.b * topAlpha + base.b * base.a * (1 - topAlpha)) / outAlpha;

        return Qt.rgba(outR, outG, outB, outAlpha);
    }

    // ---------------------------------- Coies list models in a minimal way, assumes an ID -------------
        // Extracts data field names from a ListElement (ignoring functions/methods)
    function getElementFields(element) {
        const fields = []
        for (const key in element) {
            if (typeof element[key] !== "function")
                fields.push(key)
        }
        return fields
    }

    // Copies a ListElement at `index` into a plain JS object for the given `fields`
    function cloneElement(model, index, fields) {
        const item = model.get(index)
        const copy = {}
        for (const field of fields)
            copy[field] = item[field]
        return copy
    }

    // Updates `listModelA` to match `listModelB` using `idField` as the unique identifier.
    // Two items are treated as the same item iff their `idField` values match.
    function updateListModelById(listModelA, listModelB, idField) {

            console.log("updating : .... " )

        // Infer shared field names from listModelB (or listModelA if B is empty)
        let fields = []
        if (listModelB.count > 0)
            fields = getElementFields(listModelB.get(0))
        else if (listModelA.count > 0)
            fields = getElementFields(listModelA.get(0))

        // Index desired items from listModelB by their ID
        const desiredById = new Map()
        const desiredIds = []

        for (let i = 0; i < listModelB.count; ++i) {
            const entry = cloneElement(listModelB, i, fields)
            const id = entry[idField]
            desiredById.set(id, entry)
            desiredIds.push(id)
        }

        // 1. Remove only items from listModelA whose ID is no longer in listModelB
        for (let i = listModelA.count - 1; i >= 0; --i) {
            const id = listModelA.get(i)[idField]
            if (!desiredById.has(id))
               listModelA.remove(i)
        }

        // 2. For each ID in listModelB: keep existing item (move + patch fields) or insert new
        for (let targetIdx = 0; targetIdx < desiredIds.length; ++targetIdx) {
            const id = desiredIds[targetIdx]
            const nextEntry = desiredById.get(id)

            let existingIdx = -1
            for (let j = targetIdx; j < listModelA.count; ++j) {
                if (listModelA.get(j)[idField] === id) {
                    existingIdx = j
                    break
                }
            }

            if (existingIdx === -1) {
                listModelA.insert(targetIdx, nextEntry)
            } else {
                if (existingIdx !== targetIdx)
                    listModelA.move(existingIdx, targetIdx, 1)

                const currentItem = listModelA.get(targetIdx)
                for (const field of fields) {
                    if (currentItem[field] !== nextEntry[field])
                        listModelA.setProperty(targetIdx, field, nextEntry[field])
                }
            }
        }
    }
}