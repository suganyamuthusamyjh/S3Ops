from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

out_path = r"C:\MySpace\RCA\docs\RCA_Agent_RAG_Workflow_One_Page.pptx"

prs = Presentation()
slide_layout = prs.slide_layouts[6]
slide = prs.slides.add_slide(slide_layout)

# Colors
bg = RGBColor(245, 248, 252)
navy = RGBColor(24, 38, 65)
blue = RGBColor(44, 110, 179)
gray = RGBColor(70, 78, 92)
white = RGBColor(255, 255, 255)

# Background block
shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.33), Inches(7.5))
shape.fill.solid()
shape.fill.fore_color.rgb = bg
shape.line.fill.background()

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.2), Inches(12.3), Inches(0.9))
tf = title_box.text_frame
tf.clear()
p = tf.paragraphs[0]
p.text = "RCA Agent: What Happens Behind the Scenes (RAG Workflow)"
p.font.size = Pt(34)
p.font.bold = True
p.font.color.rgb = navy

# Subtitle
sub_box = slide.shapes.add_textbox(Inches(0.5), Inches(1.0), Inches(12.3), Inches(0.5))
stf = sub_box.text_frame
stf.clear()
sp = stf.paragraphs[0]
sp.text = "Simple view for non-technical teams"
sp.font.size = Pt(18)
sp.font.color.rgb = gray

# Flow boxes content
steps = [
    ("1) Read Incident", "Take ticket details: symptoms, CI, priority, notes"),
    ("2) Retrieve Similar Cases", "Find solved incidents in ServiceNow with smart filters"),
    ("3) Rank Best Evidence", "Score similarity and keep top 3 most relevant incidents"),
    ("4) Generate RCA", "Create root cause + merged resolution from retrieved evidence"),
    ("5) Confidence + Trace", "Show confidence score and full step-by-step reasoning"),
]

left = Inches(0.5)
top = Inches(1.7)
box_w = Inches(2.45)
box_h = Inches(2.0)
gap = Inches(0.18)

for i, (head, body) in enumerate(steps):
    x = left + i * (box_w + gap)
    rect = slide.shapes.add_shape(1, x, top, box_w, box_h)
    rect.fill.solid()
    rect.fill.fore_color.rgb = white
    rect.line.color.rgb = RGBColor(210, 220, 235)
    rect.line.width = Pt(1.5)

    tbox = slide.shapes.add_textbox(x + Inches(0.12), top + Inches(0.1), box_w - Inches(0.24), box_h - Inches(0.2))
    t = tbox.text_frame
    t.clear()

    p1 = t.paragraphs[0]
    p1.text = head
    p1.font.size = Pt(16)
    p1.font.bold = True
    p1.font.color.rgb = blue

    p2 = t.add_paragraph()
    p2.text = body
    p2.font.size = Pt(12)
    p2.font.color.rgb = gray

# Arrows between boxes
for i in range(4):
    ax = left + (i + 1) * box_w + i * gap + Inches(0.02)
    ay = top + Inches(0.85)
    arrow = slide.shapes.add_textbox(ax, ay, Inches(0.14), Inches(0.3))
    at = arrow.text_frame
    at.clear()
    ap = at.paragraphs[0]
    ap.text = "→"
    ap.alignment = PP_ALIGN.CENTER
    ap.font.size = Pt(28)
    ap.font.bold = True
    ap.font.color.rgb = blue

# Bottom value strip
value = slide.shapes.add_shape(1, Inches(0.5), Inches(4.2), Inches(12.3), Inches(2.7))
value.fill.solid()
value.fill.fore_color.rgb = RGBColor(233, 241, 252)
value.line.color.rgb = RGBColor(200, 216, 238)

vbox = slide.shapes.add_textbox(Inches(0.8), Inches(4.45), Inches(11.7), Inches(2.1))
vt = vbox.text_frame
vt.clear()

vp0 = vt.paragraphs[0]
vp0.text = "Business Value"
vp0.font.size = Pt(20)
vp0.font.bold = True
vp0.font.color.rgb = navy

bullets = [
    "Faster triage: agents get likely fix direction in seconds.",
    "Better quality: recommendations are grounded in real past incidents, not generic guesses.",
    "Transparency: confidence score explains when output is strong vs. weak.",
    "Continuous improvement: user feedback improves future confidence over time.",
]
for b in bullets:
    bp = vt.add_paragraph()
    bp.text = f"• {b}"
    bp.font.size = Pt(14)
    bp.font.color.rgb = gray

prs.save(out_path)
print(out_path)
