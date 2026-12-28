from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

out_path = r"C:\MySpace\RCA\docs\RCA_Agent_Architecture_One_Slide_v2.pptx"

prs = Presentation()
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Colors
bg = RGBColor(246, 248, 252)
navy = RGBColor(18, 34, 62)
blue = RGBColor(34, 108, 184)
light_blue = RGBColor(227, 239, 252)
green = RGBColor(228, 245, 235)
orange = RGBColor(255, 243, 226)
white = RGBColor(255, 255, 255)
text = RGBColor(57, 67, 82)
muted = RGBColor(102, 113, 131)
border = RGBColor(189, 208, 234)

# Background
canvas = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.33), Inches(7.5))
canvas.fill.solid()
canvas.fill.fore_color.rgb = bg
canvas.line.fill.background()

# Title
title = slide.shapes.add_textbox(Inches(0.35), Inches(0.12), Inches(12.6), Inches(0.7)).text_frame
title.clear()
tp = title.paragraphs[0]
tp.text = "RCA Agent - System Architecture (One Slide, Revised)"
tp.font.size = Pt(29)
tp.font.bold = True
tp.font.color.rgb = navy

subtitle = slide.shapes.add_textbox(Inches(0.35), Inches(0.76), Inches(12.6), Inches(0.35)).text_frame
subtitle.clear()
sp = subtitle.paragraphs[0]
sp.text = "Incident Intake -> Retrieval -> Evidence Ranking -> RCA Generation -> Confidence + Explainability"
sp.font.size = Pt(12)
sp.font.color.rgb = muted

# Layer frames
layer1 = slide.shapes.add_shape(1, Inches(0.35), Inches(1.18), Inches(12.63), Inches(1.95))
layer1.fill.solid(); layer1.fill.fore_color.rgb = white
layer1.line.color.rgb = border

layer2 = slide.shapes.add_shape(1, Inches(0.35), Inches(3.25), Inches(12.63), Inches(2.1))
layer2.fill.solid(); layer2.fill.fore_color.rgb = white
layer2.line.color.rgb = border

layer3 = slide.shapes.add_shape(1, Inches(0.35), Inches(5.48), Inches(12.63), Inches(1.8))
layer3.fill.solid(); layer3.fill.fore_color.rgb = white
layer3.line.color.rgb = border

# Section headings
for x, y, w, text_label in [
    (0.5, 1.25, 3.7, "Input & Sources (No local fallback in this view)"),
    (0.5, 3.32, 3.6, "Core Processing Pipeline"),
    (0.5, 5.55, 3.8, "Outputs, Trust, and Operations"),
]:
    h = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(0.28))
    h.fill.solid(); h.fill.fore_color.rgb = light_blue
    h.line.color.rgb = border
    ht = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.03), Inches(w-0.1), Inches(0.2)).text_frame
    ht.clear()
    p = ht.paragraphs[0]
    p.text = text_label
    p.font.size = Pt(10.5)
    p.font.bold = True
    p.font.color.rgb = blue

# Top row blocks (removed Local JSON fallback)
blocks_top = [
    (
        0.65, 1.95, 2.95, 0.98,
        "ServiceNow Incident API",
        [
            "Primary source for incident intake",
            "Pull ticket by incident number",
        ],
    ),
    (
        3.85, 1.95, 3.2, 0.98,
        "Mandatory Fields Fetched",
        [
            "number, short_description, description",
            "cmdb_ci, assignment_group, category, priority",
            "close_notes, work_notes, comments",
        ],
    ),
    (
        7.3, 1.95, 3.0, 0.98,
        "Incident Normalization",
        [
            "Convert raw ServiceNow fields into one",
            "standard incident format for all later",
            "steps (same names, clean types, clean text).",
        ],
    ),
    (
        10.55, 1.95, 2.25, 0.98,
        "Feedback DB",
        [
            "Stores Helpful/Not Helpful",
            "Used to adjust confidence trend over time",
        ],
    ),
]

for x,y,w,h,t1,lines in blocks_top:
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(h))
    b.fill.solid(); b.fill.fore_color.rgb = green
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.07), Inches(w-0.16), Inches(h-0.1)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = t1
    p1.font.size = Pt(10.3)
    p1.font.bold = True
    p1.font.color.rgb = navy
    for l in lines:
        p = tf.add_paragraph()
        p.text = f"- {l}"
        p.font.size = Pt(8.6)
        p.font.color.rgb = text

# Core pipeline with simple breakdown
pipe = [
    (
        0.65, 3.85, 2.35,
        "Data Loader",
        [
            "Fetch + Candidate Set",
            "Find solved incidents in related context",
            "Candidate set = shortlist for comparison",
        ],
    ),
    (
        3.25, 3.85, 2.35,
        "Chunking",
        [
            "Split incident text into small parts",
            "Chunk = a small text block for search",
            "Overlap keeps meaning across boundaries",
        ],
    ),
    (
        5.85, 3.85, 2.35,
        "Embedding",
        [
            "Convert text to vectors (numbers)",
            "Vector = machine-readable meaning",
            "Used for semantic similarity match",
        ],
    ),
    (
        8.45, 3.85, 2.35,
        "Hybrid Retrieval",
        [
            "BM25 (keyword) + Vector (semantic)",
            "Rerank = reorder by final relevance",
            "Select strongest evidence",
        ],
    ),
    (
        11.05, 3.85, 1.85,
        "RCA Engine",
        [
            "Build root cause",
            "Merge resolution",
            "Prepare action steps",
        ],
    ),
]

for i, (x,y,w,t1,lines) in enumerate(pipe):
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(1.25))
    b.fill.solid(); b.fill.fore_color.rgb = orange
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.08), Inches(w-0.16), Inches(1.1)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = t1
    p1.font.size = Pt(10.3)
    p1.font.bold = True
    p1.font.color.rgb = navy
    for l in lines:
        p = tf.add_paragraph()
        p.text = f"- {l}"
        p.font.size = Pt(8.3)
        p.font.color.rgb = text

    if i < len(pipe)-1:
        ar = slide.shapes.add_textbox(Inches(x+w+0.04), Inches(y+0.48), Inches(0.2), Inches(0.25)).text_frame
        ar.clear()
        ap = ar.paragraphs[0]
        ap.text = ">"
        ap.alignment = PP_ALIGN.CENTER
        ap.font.size = Pt(17)
        ap.font.bold = True
        ap.font.color.rgb = blue

# Bottom row panels
panels = [
    (0.65, 5.95, 3.95, "RCA Output", ["Root cause hypothesis", "Merged resolution", "Action items + validation steps"]),
    (4.85, 5.95, 3.95, "Confidence Layer", ["Score = similarity + coverage + consensus + feedback", "Shows confidence percentage"]),
    (9.05, 5.95, 3.8, "Explainability + Ops", ["Step-by-step trace", "Top evidence IDs", "Reindex/reset operations"]),
]

for x,y,w,title_txt,items in panels:
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(1.05))
    b.fill.solid(); b.fill.fore_color.rgb = white
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.08), Inches(w-0.16), Inches(0.93)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = title_txt
    p1.font.size = Pt(10.3)
    p1.font.bold = True
    p1.font.color.rgb = blue
    for it in items:
        p = tf.add_paragraph()
        p.text = f"- {it}"
        p.font.size = Pt(8.5)
        p.font.color.rgb = text

# Footer
foot = slide.shapes.add_textbox(Inches(0.4), Inches(7.12), Inches(12.5), Inches(0.22)).text_frame
foot.clear()
fp = foot.paragraphs[0]
fp.text = "This version highlights mandatory fields, normalization intent, and simple stage definitions for non-technical stakeholders."
fp.font.size = Pt(9)
fp.font.color.rgb = muted

prs.save(out_path)
print(out_path)
