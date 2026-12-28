from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

out_path = r"C:\MySpace\RCA\docs\RCA_Agent_RAG_Workflow_Detailed_Architecture_One_Page.pptx"

prs = Presentation()
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Palette
bg = RGBColor(248, 250, 253)
navy = RGBColor(20, 34, 56)
blue = RGBColor(40, 102, 170)
mid_blue = RGBColor(222, 236, 252)
text = RGBColor(52, 60, 74)
muted = RGBColor(98, 109, 128)
white = RGBColor(255, 255, 255)
line = RGBColor(188, 208, 234)

# Background
canvas = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.33), Inches(7.5))
canvas.fill.solid()
canvas.fill.fore_color.rgb = bg
canvas.line.fill.background()

# Header
h = slide.shapes.add_textbox(Inches(0.4), Inches(0.15), Inches(12.6), Inches(0.7)).text_frame
h.clear()
p = h.paragraphs[0]
p.text = "RCA Agent RAG Pipeline - Detailed Architecture (One Page)"
p.font.size = Pt(30)
p.font.bold = True
p.font.color.rgb = navy

s = slide.shapes.add_textbox(Inches(0.4), Inches(0.78), Inches(12.6), Inches(0.35)).text_frame
s.clear()
sp = s.paragraphs[0]
sp.text = "Flow: Incident Intake -> Evidence Retrieval -> Ranking -> RCA Generation -> Confidence + Explainability"
sp.font.size = Pt(13)
sp.font.color.rgb = muted

# Main pipeline band
y = Inches(1.3)
step_w = Inches(2.45)
step_h = Inches(2.15)
gap = Inches(0.18)
left = Inches(0.36)

steps = [
    (
        "1) Read Incident",
        [
            "API: GET /api/incidents/{id}",
            "Load title, symptoms, CI, category, priority",
            "Fallback to live fetch if not preloaded",
            "Normalize into Incident schema",
        ],
    ),
    (
        "2) Retrieve Similar",
        [
            "ServiceNow solved incidents (same assignment group)",
            "Application filter (strict)",
            "Fallback: relax app filter if empty",
            "CI filter, then relax if empty",
        ],
    ),
    (
        "3) Rank Best Evidence",
        [
            "Chunk candidate incidents",
            "Embed chunks + query embedding",
            "Similarity score by incident",
            "Select Top-3 parent incidents",
        ],
    ),
    (
        "4) Generate RCA",
        [
            "Hypothesis agent: likely root cause",
            "Resolver agent: merge close notes",
            "Action items from closure evidence",
            "Deterministic fallback if LLM unavailable",
        ],
    ),
    (
        "5) Confidence + Trace",
        [
            "confidence = 0.4 sim + 0.3 coverage",
            "+ 0.2 consensus + 0.1 feedback",
            "Trace step-by-step diagnostics",
            "UI shows status, evidence IDs, top matches",
        ],
    ),
]

for i, (title, bullets) in enumerate(steps):
    x = left + i * (step_w + gap)
    rect = slide.shapes.add_shape(1, x, y, step_w, step_h)
    rect.fill.solid()
    rect.fill.fore_color.rgb = white
    rect.line.color.rgb = line
    rect.line.width = Pt(1.4)

    head = slide.shapes.add_shape(1, x, y, step_w, Inches(0.42))
    head.fill.solid()
    head.fill.fore_color.rgb = mid_blue
    head.line.color.rgb = line

    tf = slide.shapes.add_textbox(x + Inches(0.08), y + Inches(0.05), step_w - Inches(0.16), Inches(0.32)).text_frame
    tf.clear()
    hp = tf.paragraphs[0]
    hp.text = title
    hp.font.size = Pt(13.5)
    hp.font.bold = True
    hp.font.color.rgb = blue

    body = slide.shapes.add_textbox(x + Inches(0.1), y + Inches(0.48), step_w - Inches(0.2), step_h - Inches(0.55)).text_frame
    body.clear()
    for j, b in enumerate(bullets):
        bp = body.paragraphs[0] if j == 0 else body.add_paragraph()
        bp.text = f"- {b}"
        bp.font.size = Pt(10.5)
        bp.font.color.rgb = text

    if i < len(steps) - 1:
        arrow = slide.shapes.add_textbox(x + step_w + Inches(0.02), y + Inches(0.95), Inches(0.13), Inches(0.32)).text_frame
        arrow.clear()
        ap = arrow.paragraphs[0]
        ap.text = ">"
        ap.alignment = PP_ALIGN.CENTER
        ap.font.size = Pt(24)
        ap.font.bold = True
        ap.font.color.rgb = blue

# Lower architecture panel
panel = slide.shapes.add_shape(1, Inches(0.36), Inches(3.75), Inches(12.6), Inches(3.35))
panel.fill.solid()
panel.fill.fore_color.rgb = white
panel.line.color.rgb = line
panel.line.width = Pt(1.4)

panel_title = slide.shapes.add_textbox(Inches(0.55), Inches(3.88), Inches(4.2), Inches(0.35)).text_frame
panel_title.clear()
pt = panel_title.paragraphs[0]
pt.text = "Component Architecture & Data Contracts"
pt.font.size = Pt(15)
pt.font.bold = True
pt.font.color.rgb = navy

# 3 columns inside panel
col_x = [Inches(0.55), Inches(4.75), Inches(8.75)]
col_w = Inches(3.95)

sections = [
    (
        "Backend Services",
        [
            "DataLoader: ServiceNow fetch + filtering",
            "ChunkingService: incident -> chunks",
            "EmbeddingService + VectorStore (Chroma)",
            "RCAService: hypothesis, resolver, validator",
            "FeedbackStore: helpful ratio for confidence",
        ],
    ),
    (
        "APIs & Outputs",
        [
            "POST /api/rca/run -> workflow_id",
            "GET /api/rca/{workflow_id} -> RCAOutput",
            "Output: root cause, merged resolution, actions",
            "Top similar incidents + reference close notes",
            "Full trace[] for explainability/audit",
        ],
    ),
    (
        "Operational Behavior",
        [
            "Strict retrieval first, relax when empty",
            "No-evidence case still returns safe RCA fallback",
            "Reindex and embeddings reset for maintenance",
            "Frontend displays processing steps + trace",
            "Low confidence means weak evidence linkage",
        ],
    ),
]

for idx, (title, bullets) in enumerate(sections):
    x = col_x[idx]
    box = slide.shapes.add_textbox(x, Inches(4.2), col_w, Inches(2.7)).text_frame
    box.clear()
    tp = box.paragraphs[0]
    tp.text = title
    tp.font.size = Pt(13)
    tp.font.bold = True
    tp.font.color.rgb = blue
    for b in bullets:
        bp = box.add_paragraph()
        bp.text = f"- {b}"
        bp.font.size = Pt(10.5)
        bp.font.color.rgb = text

# vertical separators
for x in [Inches(4.53), Inches(8.53)]:
    sep = slide.shapes.add_shape(1, x, Inches(4.18), Inches(0.01), Inches(2.8))
    sep.fill.solid()
    sep.fill.fore_color.rgb = line
    sep.line.fill.background()

# Footer
f = slide.shapes.add_textbox(Inches(0.42), Inches(7.15), Inches(12.5), Inches(0.24)).text_frame
f.clear()
fp = f.paragraphs[0]
fp.text = "RAG = Retrieve evidence first, then generate RCA. Confidence and trace expose reliability for each run."
fp.font.size = Pt(10)
fp.font.color.rgb = muted

prs.save(out_path)
print(out_path)
