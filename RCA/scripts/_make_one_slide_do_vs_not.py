from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor

out_path = r"C:\MySpace\RCA\docs\RCA_Agent_One_Slide_Do_vs_Not_Do.pptx"

prs = Presentation()
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Theme colors
bg = RGBColor(248, 250, 253)
navy = RGBColor(22, 36, 60)
blue = RGBColor(39, 104, 177)
text = RGBColor(58, 67, 83)
muted = RGBColor(104, 114, 133)
green_bg = RGBColor(231, 246, 237)
red_bg = RGBColor(252, 236, 236)
white = RGBColor(255, 255, 255)
line = RGBColor(198, 214, 236)

# Background
shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.33), Inches(7.5))
shape.fill.solid()
shape.fill.fore_color.rgb = bg
shape.line.fill.background()

# Title
t = slide.shapes.add_textbox(Inches(0.45), Inches(0.2), Inches(12.4), Inches(0.8)).text_frame
t.clear()
p = t.paragraphs[0]
p.text = "RCA Agent - What It Does vs What It Does Not Do"
p.font.size = Pt(31)
p.font.bold = True
p.font.color.rgb = navy

# Subtitle
s = slide.shapes.add_textbox(Inches(0.45), Inches(0.95), Inches(12.4), Inches(0.35)).text_frame
s.clear()
sp = s.paragraphs[0]
sp.text = "One-slide executive summary"
sp.font.size = Pt(14)
sp.font.color.rgb = muted

# Left panel: Does
left = slide.shapes.add_shape(1, Inches(0.45), Inches(1.45), Inches(6.15), Inches(5.6))
left.fill.solid()
left.fill.fore_color.rgb = white
left.line.color.rgb = line

left_head = slide.shapes.add_shape(1, Inches(0.45), Inches(1.45), Inches(6.15), Inches(0.55))
left_head.fill.solid()
left_head.fill.fore_color.rgb = green_bg
left_head.line.color.rgb = line

lh = slide.shapes.add_textbox(Inches(0.65), Inches(1.58), Inches(5.7), Inches(0.28)).text_frame
lh.clear()
lhp = lh.paragraphs[0]
lhp.text = "What the RCA Agent DOES"
lhp.font.size = Pt(16)
lhp.font.bold = True
lhp.font.color.rgb = blue

left_text = [
    "Reads the selected incident context (symptoms, CI, category, priority).",
    "Retrieves similar solved incidents from historical ServiceNow evidence.",
    "Uses chunking + semantic similarity to rank best evidence.",
    "Generates grounded root cause and merged resolution guidance.",
    "Calculates confidence from similarity, coverage, consensus, feedback.",
    "Shows full trace so users can audit why output was produced.",
    "Captures Helpful/Not Helpful feedback to improve future scoring.",
]

lt = slide.shapes.add_textbox(Inches(0.7), Inches(2.08), Inches(5.75), Inches(4.8)).text_frame
lt.clear()
for i, line_text in enumerate(left_text):
    para = lt.paragraphs[0] if i == 0 else lt.add_paragraph()
    para.text = f"- {line_text}"
    para.font.size = Pt(12)
    para.font.color.rgb = text

# Right panel: Does not
right = slide.shapes.add_shape(1, Inches(6.75), Inches(1.45), Inches(6.13), Inches(5.6))
right.fill.solid()
right.fill.fore_color.rgb = white
right.line.color.rgb = line

right_head = slide.shapes.add_shape(1, Inches(6.75), Inches(1.45), Inches(6.13), Inches(0.55))
right_head.fill.solid()
right_head.fill.fore_color.rgb = red_bg
right_head.line.color.rgb = line

rh = slide.shapes.add_textbox(Inches(6.95), Inches(1.58), Inches(5.7), Inches(0.28)).text_frame
rh.clear()
rhp = rh.paragraphs[0]
rhp.text = "What the RCA Agent DOES NOT Do"
rhp.font.size = Pt(16)
rhp.font.bold = True
rhp.font.color.rgb = blue

right_text = [
    "Does not guarantee 100% correctness for every incident.",
    "Does not auto-execute production fixes or changes.",
    "Does not replace human approval for final closure decisions.",
    "Does not provide complete journal history in all SN setups by default.",
    "Does not persist workflows durably across restarts yet.",
    "Does not include full enterprise security controls by default.",
    "Does not remove need for reindex/ops maintenance after major data changes.",
]

rt = slide.shapes.add_textbox(Inches(6.98), Inches(2.08), Inches(5.72), Inches(4.8)).text_frame
rt.clear()
for i, line_text in enumerate(right_text):
    para = rt.paragraphs[0] if i == 0 else rt.add_paragraph()
    para.text = f"- {line_text}"
    para.font.size = Pt(12)
    para.font.color.rgb = text

# Footer note
f = slide.shapes.add_textbox(Inches(0.5), Inches(7.12), Inches(12.4), Inches(0.25)).text_frame
f.clear()
fp = f.paragraphs[0]
fp.text = "Bottom line: It is an evidence-first decision support assistant, not an autonomous change engine."
fp.font.size = Pt(10)
fp.font.color.rgb = muted

prs.save(out_path)
print(out_path)
