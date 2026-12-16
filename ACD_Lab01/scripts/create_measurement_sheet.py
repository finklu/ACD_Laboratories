#!/usr/bin/env python3
"""Generate a hand-in-ready laboratory measurement Excel workbook for ACD Lab 01."""

from pathlib import Path
from openpyxl import Workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.utils import get_column_letter


ROOT = Path(__file__).resolve().parent.parent
OUT_PATH = ROOT / "assets" / "data" / "ACD_Lab01_Measurements.xlsx"

# Styling palette
FONT_NAME = "Liberation Sans"
FILL_TITLE = PatternFill("solid", fgColor="1F4E79")
FILL_HDR_MAIN = PatternFill("solid", fgColor="D9E1F2")
FILL_HDR_SUB = PatternFill("solid", fgColor="EDEDED")
FILL_CALC = PatternFill("solid", fgColor="F5F7FA")
FILL_ZEBRA = PatternFill("solid", fgColor="FAFAFA")
FILL_META = PatternFill("solid", fgColor="F2F4F8")

FONT_TITLE = Font(name=FONT_NAME, size=13, bold=True, color="FFFFFF")
FONT_SEC = Font(name=FONT_NAME, size=11, bold=True, color="1F4E79")
FONT_HDR = Font(name=FONT_NAME, size=10, bold=True, color="000000")
FONT_HDR_IT = Font(name=FONT_NAME, size=10, bold=True, italic=True, color="000000")
FONT_META_LBL = Font(name=FONT_NAME, size=9.5, bold=True, color="333333")
FONT_META_VAL = Font(name=FONT_NAME, size=9.5, bold=False, color="000000")
FONT_DATA = Font(name=FONT_NAME, size=10, bold=False, color="000000")
FONT_CALC = Font(name=FONT_NAME, size=10, bold=False, color="1F4E79")
FONT_NOTE = Font(name=FONT_NAME, size=8.5, italic=True, color="444444")

THIN_GRAY = Side(style="thin", color="B8B8B8")
THIN_BLK = Side(style="thin", color="000000")
MED_BLK = Side(style="medium", color="000000")

BORDER_CELL = Border(left=THIN_GRAY, right=THIN_GRAY, top=THIN_GRAY, bottom=THIN_GRAY)
BORDER_HDR = Border(left=THIN_GRAY, right=THIN_GRAY, top=THIN_BLK, bottom=THIN_BLK)

ALIGN_C = Alignment(horizontal="center", vertical="center", wrap_text=True)
ALIGN_L = Alignment(horizontal="left", vertical="center", wrap_text=True)
ALIGN_R = Alignment(horizontal="right", vertical="center")


def set_border(cell, left=None, right=None, top=None, bottom=None):
    b = cell.border
    cell.border = Border(
        left=left if left is not None else b.left,
        right=right if right is not None else b.right,
        top=top if top is not None else b.top,
        bottom=bottom if bottom is not None else b.bottom,
    )


def style_range(ws, min_row, max_row, min_col, max_col, *, font=None, fill=None, border=None, alignment=None, num_format=None):
    for r in range(min_row, max_row + 1):
        for c in range(min_col, max_col + 1):
            cell = ws.cell(row=r, column=c)
            if font is not None:
                cell.font = font
            if fill is not None:
                cell.fill = fill
            if border is not None:
                cell.border = border
            if alignment is not None:
                cell.alignment = alignment
            if num_format is not None:
                cell.number_format = num_format


def setup_print(ws, landscape=False):
    ws.views.sheetView[0].showGridLines = True
    ws.page_setup.paperSize = ws.PAPERSIZE_A4
    ws.page_setup.orientation = ws.ORIENTATION_LANDSCAPE if landscape else ws.ORIENTATION_PORTRAIT
    ws.sheet_properties.pageSetUpPr.fitToPage = True
    ws.page_setup.fitToWidth = 1
    ws.page_setup.fitToHeight = 1
    ws.page_margins.left = 0.5
    ws.page_margins.right = 0.5
    ws.page_margins.top = 0.5
    ws.page_margins.bottom = 0.5


def build_overview(wb):
    ws = wb.active
    ws.title = "Overview"

    # Title banner
    ws.merge_cells("A1:G1")
    ws["A1"] = "ACD Lab 01 — Active Band Pass Filter (Chapter 2.3): Measurement Sheet"
    style_range(ws, 1, 1, 1, 7, font=FONT_TITLE, fill=FILL_TITLE, alignment=ALIGN_L)
    ws.row_dimensions[1].height = 28

    # Metadata block
    meta_rows = [
        ("Student:", "Lucas Fink", "Course:", "ACD Laboratory (WS2026)", "Lab Place:", "N = 3", ""),
        ("Date:", "", "Ambient Temp. TA / °C:", "", "Supply / IC:", "VCC = +5 V, VEE = -5 V | LM4562", ""),
    ]
    for idx, row_vals in enumerate(meta_rows, start=2):
        ws.row_dimensions[idx].height = 26
        ws.cell(idx, 1, row_vals[0])
        ws.cell(idx, 2, row_vals[1])
        ws.cell(idx, 3, row_vals[2])
        ws.cell(idx, 4, row_vals[3])
        ws.cell(idx, 5, row_vals[4])
        ws.merge_cells(start_row=idx, start_column=6, end_row=idx, end_column=7)
        ws.cell(idx, 6, row_vals[5])
        for c in range(1, 8):
            cell = ws.cell(idx, c)
            cell.fill = FILL_META
            cell.border = BORDER_CELL
            cell.font = FONT_META_LBL if c in (1, 3, 5) else FONT_META_VAL
            cell.alignment = ALIGN_L

    # Section 1: Key Filter Parameters
    ws.merge_cells("A5:G5")
    ws["A5"] = "Table 1: Key Filter Parameters (Specification, PSpice E24 Simulation, and Laboratory Measurement)"
    ws["A5"].font = FONT_SEC
    ws["A5"].alignment = ALIGN_L
    ws.row_dimensions[5].height = 22

    headers_t1 = [
        "Filter Type", "Parameter", "Specified", "Simulated (E24)", "Measured", "Abs. Dev. Δ", "Rel. Dev. δ / %"
    ]
    ws.row_dimensions[6].height = 24
    for c, h in enumerate(headers_t1, start=1):
        cell = ws.cell(6, c, h)
        cell.font = FONT_HDR
        cell.fill = FILL_HDR_MAIN
        cell.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=MED_BLK, bottom=MED_BLK)
        cell.alignment = ALIGN_C

    t1_rows = [
        ("Butterworth", "G(f0) / dB", 20.00, 22.69, "0.00"),
        ("Butterworth", "f0 / Hz", 4623.0, 4571.3, "0.0"),
        ("Butterworth", "fl / Hz", 4150.0, 4241.9, "0.0"),
        ("Butterworth", "fu / Hz", 5150.0, 4924.2, "0.0"),
        ("Butterworth", "B / Hz", 1000.0, 682.4, "0.0"),
        ("Chebyshev (1 dB)", "G(f0) / dB", 20.00, 17.29, "0.00"),
        ("Chebyshev (1 dB)", "Gmax / dB", 21.00, 19.21, "0.00"),
        ("Chebyshev (1 dB)", "f0 / Hz", 4623.0, 4603.7, "0.0"),
        ("Chebyshev (1 dB)", "fl / Hz", 4150.0, 4071.5, "0.0"),
        ("Chebyshev (1 dB)", "fu / Hz", 5150.0, 5195.5, "0.0"),
        ("Chebyshev (1 dB)", "B / Hz", 1000.0, 1124.0, "0.0"),
    ]

    for offset, (ftype, param, spec, sim, fmt) in enumerate(t1_rows):
        r = 7 + offset
        ws.row_dimensions[r].height = 20
        ws.cell(r, 1, ftype)
        ws.cell(r, 2, param)
        ws.cell(r, 3, spec)
        ws.cell(r, 4, sim)
        if param == "B / Hz" and ftype == "Butterworth":
            ws.cell(r, 5, '=IF(OR(E9="",E10=""),"",E10-E9)')
        elif param == "B / Hz":
            ws.cell(r, 5, '=IF(OR(E15="",E16=""),"",E16-E15)')
        else:
            ws.cell(r, 5, None)
        ws.cell(r, 6, f'=IF(E{r}="","",E{r}-D{r})')
        ws.cell(r, 7, f'=IF(E{r}="","",(E{r}-D{r})/D{r}*100)')

        for c in range(1, 8):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            if c in (6, 7) or (c == 5 and param == "B / Hz"):
                cell.fill = FILL_CALC
                cell.font = FONT_CALC
            else:
                cell.fill = FILL_ZEBRA if offset % 2 == 1 and c != 5 else PatternFill(fill_type=None)
                cell.font = FONT_DATA
            if c in (1, 2):
                cell.alignment = ALIGN_L
            else:
                cell.alignment = ALIGN_R
                cell.number_format = "0.00" if c == 7 else fmt

        if r in (11, 17):
            for c in range(1, 8):
                set_border(ws.cell(r, c), bottom=MED_BLK)

    ws.merge_cells("A7:A11")
    ws.merge_cells("A12:A17")
    for anchor in ("A7", "A12"):
        ws[anchor].font = FONT_HDR
        ws[anchor].alignment = ALIGN_C
    set_border(ws["A11"], bottom=MED_BLK)
    set_border(ws["A17"], bottom=MED_BLK)
    for r in range(6, 18):
        set_border(ws.cell(r, 5), left=MED_BLK)

    # Section 2: Step Response Measurements
    ws.merge_cells("A19:G19")
    ws["A19"] = "Table 2: Step Response Measurements ({Figure 9})"
    ws["A19"].font = FONT_SEC
    ws["A19"].alignment = ALIGN_L
    ws.row_dimensions[19].height = 22

    headers_t2 = [
        "Filter Type", "Ustep / mV", "Uout,peak+ / mV", "Uout,peak- / mV", "tpeak / ms", "tsettle / ms", "Scope File"
    ]
    ws.row_dimensions[20].height = 28
    for c, h in enumerate(headers_t2, start=1):
        cell = ws.cell(20, c, h)
        cell.font = FONT_HDR
        cell.fill = FILL_HDR_MAIN
        cell.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=MED_BLK, bottom=MED_BLK)
        cell.alignment = ALIGN_C

    for idx, ftype in enumerate(["Butterworth", "Chebyshev (1 dB)"]):
        r = 21 + idx
        ws.row_dimensions[r].height = 20
        ws.cell(r, 1, ftype)
        for c in range(1, 8):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            cell.font = FONT_HDR if c == 1 else FONT_DATA
            cell.alignment = ALIGN_L if c in (1, 7) else ALIGN_R
            if r == 22:
                set_border(cell, bottom=MED_BLK)

    # Section 3: Measured Component Values
    ws.merge_cells("A24:G24")
    ws["A24"] = "Table 3: Verification of Actual Component Values (R and C)"
    ws["A24"].font = FONT_SEC
    ws["A24"].alignment = ALIGN_L
    ws.row_dimensions[24].height = 22

    ws.row_dimensions[25].height = 20
    ws.row_dimensions[26].height = 22
    ws.merge_cells("A25:A26")
    ws["A25"] = "Component"
    ws.merge_cells("B25:D25")
    ws["B25"] = "Butterworth"
    ws.merge_cells("E25:G25")
    ws["E25"] = "Chebyshev (1 dB)"

    sub_t3 = ["", "Nominal", "Measured", "δ / %", "Nominal", "Measured", "δ / %"]
    for c in range(1, 8):
        top_cell = ws.cell(25, c)
        sub_cell = ws.cell(26, c, sub_t3[c - 1] if c > 1 else None)
        top_cell.font = FONT_HDR
        sub_cell.font = FONT_HDR
        top_cell.fill = FILL_HDR_MAIN
        sub_cell.fill = FILL_HDR_SUB
        top_cell.alignment = ALIGN_C
        sub_cell.alignment = ALIGN_C
        top_cell.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=MED_BLK, bottom=THIN_BLK)
        sub_cell.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=THIN_BLK, bottom=MED_BLK)
    set_border(ws["A25"], top=MED_BLK, left=THIN_GRAY, right=MED_BLK)
    set_border(ws["A26"], bottom=MED_BLK, left=THIN_GRAY, right=MED_BLK)
    set_border(ws["D25"], right=MED_BLK)
    set_border(ws["D26"], right=MED_BLK)

    comp_rows = [
        ("R1 / Ω", 5600, 6800, "0.0"),
        ("R2 / Ω", 47000, 82000, "0.0"),
        ("R3 / Ω", 300, 180, "0.0"),
        ("R4 / Ω", 4700, 5600, "0.0"),
        ("R5 / Ω", 43000, 68000, "0.0"),
        ("R6 / Ω", 270, 150, "0.0"),
        ("C1 / nF", 10.0, 10.0, "0.00"),
        ("C2 / nF", 10.0, 10.0, "0.00"),
        ("C3 / nF", 10.0, 10.0, "0.00"),
        ("C4 / nF", 10.0, 10.0, "0.00"),
    ]
    for idx, (comp, nom_bw, nom_cb, fmt) in enumerate(comp_rows):
        r = 27 + idx
        ws.row_dimensions[r].height = 19
        ws.cell(r, 1, comp)
        ws.cell(r, 2, nom_bw)
        ws.cell(r, 4, f'=IF(C{r}="","",(C{r}-B{r})/B{r}*100)')
        ws.cell(r, 5, nom_cb)
        ws.cell(r, 7, f'=IF(F{r}="","",(F{r}-E{r})/E{r}*100)')

        for c in range(1, 8):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            if c in (4, 7):
                cell.fill = FILL_CALC
                cell.font = FONT_CALC
                cell.number_format = "0.00"
            else:
                cell.font = FONT_HDR if c == 1 else FONT_DATA
                if c in (2, 3, 5, 6):
                    cell.number_format = fmt
            cell.alignment = ALIGN_L if c == 1 else ALIGN_R
        set_border(ws.cell(r, 1), right=MED_BLK)
        set_border(ws.cell(r, 4), right=MED_BLK)
        if r == 36:
            for c in range(1, 8):
                set_border(ws.cell(r, c), bottom=MED_BLK)

    ws.merge_cells("A38:G38")
    ws["A38"] = "Notes: Relative deviations δ refer to nominal E24/NP0 values (Tables 1–3) or simulated values (Table 1). White cells are measurement inputs; shaded cells calculate automatically."
    ws["A38"].font = FONT_NOTE
    ws["A38"].alignment = ALIGN_L

    widths = [18, 17, 17, 17, 14, 15, 16]
    for i, w in enumerate(widths, start=1):
        ws.column_dimensions[get_column_letter(i)].width = w

    setup_print(ws)


def build_bode_sheet(wb, sheet_name, filter_label):
    ws = wb.create_sheet(title=sheet_name)

    ws.merge_cells("A1:F1")
    ws["A1"] = f"Frequency Response Measurements — {filter_label}"
    style_range(ws, 1, 1, 1, 6, font=FONT_TITLE, fill=FILL_TITLE, alignment=ALIGN_L)
    ws.row_dimensions[1].height = 26

    # Metadata & constant boundary conditions
    ws.row_dimensions[2].height = 26
    ws.row_dimensions[3].height = 22
    meta = [
        (2, [("Student:", "Lucas Fink"), ("Supply:", "VCC = +5 V, VEE = -5 V"), ("Lab Place:", "N = 3")]),
        (3, [("Uin(pp) / mV:", 200), ("DC-Offset / V:", 0), ("Ambient TA / °C:", "")]),
    ]
    for r, pairs in meta:
        for idx, (k, v) in enumerate(pairs):
            c_lbl = 1 + idx * 2
            c_val = c_lbl + 1
            c1 = ws.cell(r, c_lbl, k)
            c2 = ws.cell(r, c_val, v)
            c1.font = FONT_META_LBL
            c2.font = FONT_META_VAL
            c1.fill = FILL_META
            c2.fill = PatternFill(fill_type=None) if (r == 3 and idx in (0, 2)) else FILL_META
            c1.border = BORDER_CELL
            c2.border = BORDER_CELL
            c1.alignment = ALIGN_L
            c2.alignment = ALIGN_R if isinstance(v, (int, float)) else ALIGN_L
            if r == 3 and idx == 0:
                c2.number_format = "0.0"

    # Table headers (Guideline 1.4: adjusted | measured | calculated)
    ws.row_dimensions[5].height = 20

    ws.row_dimensions[6].height = 22
    ws["A5"] = "adjusted"
    ws.merge_cells("B5:D5")
    ws["B5"] = "measured"
    ws.merge_cells("E5:F5")
    ws["E5"] = "calculated"

    sub_headers = ["f / Hz", "Uout(pp) / V", "Gmeas / dB", "φ / °", "Gcalc / dB", "ΔG / dB"]
    for c, h in enumerate(sub_headers, start=1):
        top = ws.cell(5, c)
        sub = ws.cell(6, c, h)
        top.font = FONT_HDR
        sub.font = FONT_HDR
        top.fill = FILL_HDR_MAIN
        sub.fill = FILL_HDR_SUB
        top.alignment = ALIGN_C
        sub.alignment = ALIGN_C
        top.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=MED_BLK, bottom=THIN_BLK)
        sub.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=THIN_BLK, bottom=MED_BLK)
    for r in (5, 6):
        set_border(ws.cell(r, 1), right=MED_BLK)
        set_border(ws.cell(r, 4), right=MED_BLK)

    # 30 blank sweep rows
    n_rows = 30
    for i in range(n_rows):
        r = 7 + i
        ws.row_dimensions[r].height = 19
        ws.cell(r, 5, f'=IF(OR(B{r}="",B{r}<=0),"",20*LOG10((B{r}*1000)/$B$3))')
        ws.cell(r, 6, f'=IF(OR(C{r}="",E{r}=""),"",C{r}-E{r})')

        fmts = ["0.0", "0.000", "0.00", "0.0", "0.00", "0.00"]
        for c in range(1, 7):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            cell.alignment = ALIGN_R
            cell.number_format = fmts[c - 1]
            if c in (5, 6):
                cell.fill = FILL_CALC
                cell.font = FONT_CALC
            else:
                cell.font = FONT_DATA
        set_border(ws.cell(r, 1), right=MED_BLK)
        set_border(ws.cell(r, 4), right=MED_BLK)
        if i == n_rows - 1:
            for c in range(1, 7):
                set_border(ws.cell(r, c), bottom=MED_BLK)

    note_row = 7 + n_rows + 1
    ws.merge_cells(start_row=note_row, start_column=1, end_row=note_row, end_column=6)
    ws.cell(
        note_row, 1,
        "Notes: Constant excitation Uin(pp) in cell B3 (sine wave, DC-Offset = 0 V). Gcalc = 20·log10(Uout(pp)/Uin(pp)); ΔG = Gmeas - Gcalc.",
    )
    ws.cell(note_row, 1).font = FONT_NOTE
    ws.cell(note_row, 1).alignment = ALIGN_L

    ws.freeze_panes = "A7"
    for c, w in enumerate([16, 16, 15, 19, 15, 14], start=1):
        ws.column_dimensions[get_column_letter(c)].width = w

    setup_print(ws)


def build_combined_table(wb):
    ws = wb.create_sheet(title="Combined_Table")

    ws.merge_cells("A1:G1")
    ws["A1"] = "Combined Frequency Response Summary (Report Table 4.1)"
    style_range(ws, 1, 1, 1, 7, font=FONT_TITLE, fill=FILL_TITLE, alignment=ALIGN_L)
    ws.row_dimensions[1].height = 26

    ws.merge_cells("A2:G2")
    ws["A2"] = "Conditions: VCC = +5 V, VEE = -5 V, ûin = 100 mV (Uin(pp) = 200 mV), DC-Offset = 0 V (auto-linked from Bode_Butterworth & Bode_Chebyshev)"
    ws["A2"].font = FONT_NOTE
    ws["A2"].fill = FILL_META
    ws["A2"].alignment = ALIGN_L
    ws.row_dimensions[2].height = 26

    # 3-row header matching chapters/04_tables.typ
    for r in (4, 5, 6):
        ws.row_dimensions[r].height = 20
    ws.merge_cells("A4:A5")
    ws["A4"] = "adjusted"
    ws.merge_cells("B4:G4")
    ws["B4"] = "measured"
    ws.merge_cells("B5:D5")
    ws["B5"] = "Butterworth"
    ws.merge_cells("E5:G5")
    ws["E5"] = "Chebyshev (1 dB)"

    cols_h = ["f / Hz", "Uout(pp) / V", "G / dB", "φ / °", "Uout(pp) / V", "G / dB", "φ / °"]
    for c, h in enumerate(cols_h, start=1):
        ws.cell(6, c, h)

    for r in (4, 5, 6):
        for c in range(1, 8):
            cell = ws.cell(r, c)
            cell.font = FONT_HDR
            cell.fill = FILL_HDR_SUB if r == 6 else FILL_HDR_MAIN
            cell.alignment = ALIGN_C
            cell.border = BORDER_CELL
            if r == 4:
                set_border(cell, top=MED_BLK)
            if r == 6:
                set_border(cell, bottom=MED_BLK)
        set_border(ws.cell(r, 1), right=MED_BLK)
        set_border(ws.cell(r, 4), right=MED_BLK)

    n_rows = 30
    fmts = ["0.0", "0.000", "0.00", "0.0", "0.000", "0.00", "0.0"]
    for i in range(n_rows):
        r = 7 + i
        ws.row_dimensions[r].height = 19
        ws.cell(r, 1, f'=IF(Bode_Butterworth!A{r}="","",Bode_Butterworth!A{r})')
        ws.cell(r, 2, f'=IF(Bode_Butterworth!B{r}="","",Bode_Butterworth!B{r})')
        ws.cell(r, 3, f'=IF(Bode_Butterworth!C{r}="","",Bode_Butterworth!C{r})')
        ws.cell(r, 4, f'=IF(Bode_Butterworth!D{r}="","",Bode_Butterworth!D{r})')
        ws.cell(r, 5, f'=IF(Bode_Chebyshev!B{r}="","",Bode_Chebyshev!B{r})')
        ws.cell(r, 6, f'=IF(Bode_Chebyshev!C{r}="","",Bode_Chebyshev!C{r})')
        ws.cell(r, 7, f'=IF(Bode_Chebyshev!D{r}="","",Bode_Chebyshev!D{r})')

        for c in range(1, 8):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            cell.font = FONT_CALC
            cell.fill = FILL_ZEBRA if i % 2 == 1 else PatternFill(fill_type=None)
            cell.alignment = ALIGN_R
            cell.number_format = fmts[c - 1]
        set_border(ws.cell(r, 1), right=MED_BLK)
        set_border(ws.cell(r, 4), right=MED_BLK)
        if i == n_rows - 1:
            for c in range(1, 8):
                set_border(ws.cell(r, c), bottom=MED_BLK)

    ws.freeze_panes = "A7"
    for c, w in enumerate([14, 15, 13, 12, 15, 13, 12], start=1):
        ws.column_dimensions[get_column_letter(c)].width = w

    setup_print(ws)


def build_instrument_list(wb):
    ws = wb.create_sheet(title="Instrument_List")

    ws.merge_cells("A1:D1")
    ws["A1"] = "Instrument and Device List"
    style_range(ws, 1, 1, 1, 4, font=FONT_TITLE, fill=FILL_TITLE, alignment=ALIGN_L)
    ws.row_dimensions[1].height = 26

    headers = ["Designation / Type", "Model", "Device / Serial No.", "Measuring Ranges / Notes"]
    ws.row_dimensions[3].height = 24
    for c, h in enumerate(headers, start=1):
        cell = ws.cell(3, c, h)
        cell.font = FONT_HDR
        cell.fill = FILL_HDR_MAIN
        cell.alignment = ALIGN_C
        cell.border = Border(left=THIN_GRAY, right=THIN_GRAY, top=MED_BLK, bottom=MED_BLK)

    devices = [
        "Digital Storage Oscilloscope",
        "Oscilloscope Probes (2x Passive 10:1)",
        "Dual DC Power Supply",
        "Digital Multimeter",
        "LCR Meter",
        "Prototype Board (LM4562 Circuit)",
        "Function Generator (if external)",
    ]
    for idx, dev in enumerate(devices):
        r = 4 + idx
        ws.row_dimensions[r].height = 24
        ws.cell(r, 1, dev)
        for c in range(1, 5):
            cell = ws.cell(r, c)
            cell.border = BORDER_CELL
            cell.font = FONT_HDR if c == 1 else FONT_DATA
            cell.alignment = ALIGN_L
            if idx == len(devices) - 1:
                set_border(cell, bottom=MED_BLK)

    for c, w in enumerate([32, 22, 22, 36], start=1):
        ws.column_dimensions[get_column_letter(c)].width = w

    setup_print(ws)


def main():
    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    wb = Workbook()
    build_overview(wb)
    build_bode_sheet(wb, "Bode_Butterworth", "Butterworth")
    build_bode_sheet(wb, "Bode_Chebyshev", "Chebyshev (1 dB Ripple)")
    build_combined_table(wb)
    build_instrument_list(wb)
    wb.save(OUT_PATH)
    print(f"Created {OUT_PATH} with sheets: {wb.sheetnames}")


if __name__ == "__main__":
    main()
