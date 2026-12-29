/*
 * Copyright 2026 Orbylis Desktop Project
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

// Printing: the engine writes the document as a PDF; liborbyliscraft prints its pages through poppler.
namespace Quill.Printing {
    public async void print (DocumentView view, Gtk.Window parent, string job_name) throws Error {
        var temp = OrbylisCraft.Printing.temp_path ("quill");
        var exported = yield view.export_pdf (temp);
        if (!exported.ok) {
            throw new IOError.FAILED (exported.error ?? "could not prepare the document");
        }
        yield OrbylisCraft.Printing.print ("quill", temp, parent, job_name, "document");
    }
}
