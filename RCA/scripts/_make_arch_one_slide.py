from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

out_path = r"C:\MySpace\RCA\docs\RCA_Agent_Architecture_One_Slide.pptx"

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
title = slide.shapes.add_textbox(Inches(0.35), Inches(0.15), Inches(12.6), Inches(0.7)).text_frame
title.clear()
tp = title.paragraphs[0]
tp.text = "RCA Agent - System Architecture (One Slide)"
tp.font.size = Pt(31)
tp.font.bold = True
tp.font.color.rgb = navy

subtitle = slide.shapes.add_textbox(Inches(0.35), Inches(0.82), Inches(12.6), Inches(0.35)).text_frame
subtitle.clear()
sp = subtitle.paragraphs[0]
sp.text = "Incident Intake -> Retrieval -> Evidence Ranking -> RCA Generation -> Confidence + Explainability"
sp.font.size = Pt(13)
sp.font.color.rgb = muted

# Layer labels
layer1 = slide.shapes.add_shape(1, Inches(0.35), Inches(1.25), Inches(12.63), Inches(1.45))
layer1.fill.solid(); layer1.fill.fore_color.rgb = white
layer1.line.color.rgb = border

layer2 = slide.shapes.add_shape(1, Inches(0.35), Inches(2.9), Inches(12.63), Inches(2.15))
layer2.fill.solid(); layer2.fill.fore_color.rgb = white
layer2.line.color.rgb = border

layer3 = slide.shapes.add_shape(1, Inches(0.35), Inches(5.2), Inches(12.63), Inches(2.1))
layer3.fill.solid(); layer3.fill.fore_color.rgb = white
layer3.line.color.rgb = border

# Section headings
for x, y, w, text_label, color in [
    (0.5, 1.33, 2.3, "Input & Sources", light_blue),
    (0.5, 2.98, 3.2, "Core Processing Pipeline", light_blue),
    (0.5, 5.28, 3.8, "Outputs, Ops, and Trust", light_blue),
]:
    h = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(0.28))
    h.fill.solid(); h.fill.fore_color.rgb = color
    h.line.color.rgb = border
    ht = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.03), Inches(w-0.1), Inches(0.2)).text_frame
    ht.clear()
    p = ht.paragraphs[0]
    p.text = text_label
    p.font.size = Pt(11)
    p.font.bold = True
    p.font.color.rgb = blue

# Top row blocks
blocks_top = [
    (0.7, 1.75, 2.9, 0.75, "ServiceNow Incident API", "Primary live source"),
    (3.95, 1.75, 2.9, 0.75, "Local JSON Fallback", "When ServiceNow unavailable"),
    (7.2, 1.75, 2.9, 0.75, "Incident Normalization", "Unified internal schema"),
    (10.45, 1.75, 2.2, 0.75, "Feedback DB", "Helpful ratio"),
]

for x,y,w,h,t1,t2 in blocks_top:
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(h))
    b.fill.solid(); b.fill.fore_color.rgb = green
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.08), Inches(w-0.16), Inches(h-0.12)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = t1
    p1.font.size = Pt(11)
    p1.font.bold = True
    p1.font.color.rgb = navy
    p2 = tf.add_paragraph()
    p2.text = t2
    p2.font.size = Pt(9)
    p2.font.color.rgb = text

# Middle pipeline blocks
pipe = [
    (0.7, 3.45, 2.2, "Data Loader", "Fetch + candidate set"),
    (3.15, 3.45, 2.2, "Chunking", "Split incidents into chunks"),
    (5.6, 3.45, 2.2, "Embedding", "Vectorize chunks/query"),
    (8.05, 3.45, 2.2, "Hybrid Retrieval", "BM25 + Vector + Rerank"),
    (10.5, 3.45, 2.2, "RCA Engine", "Root cause + resolution"),
]

for i, (x,y,w,t1,t2) in enumerate(pipe):
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(1.25))
    b.fill.solid(); b.fill.fore_color.rgb = orange
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.13), Inches(w-0.16), Inches(1.0)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = t1
    p1.font.size = Pt(11)
    p1.font.bold = True
    p1.font.color.rgb = navy
    p2 = tf.add_paragraph()
    p2.text = t2
    p2.font.size = Pt(9)
    p2.font.color.rgb = text

    if i < len(pipe)-1:
        ar = slide.shapes.add_textbox(Inches(x+w+0.08), Inches(y+0.5), Inches(0.2), Inches(0.25)).text_frame
        ar.clear()
        ap = ar.paragraphs[0]
        ap.text = ">"
        ap.alignment = PP_ALIGN.CENTER
        ap.font.size = Pt(18)
        ap.font.bold = True
        ap.font.color.rgb = blue

# Bottom row panels
panels = [
    (0.7, 5.75, 3.9, "RCA Output", ["Root cause hypothesis", "Merged resolution", "Action items + validation"]),
    (4.95, 5.75, 3.9, "Confidence Layer", ["Similarity + coverage", "Consensus + feedback", "Single confidence score"]),
    (9.2, 5.75, 3.5, "Explainability", ["Step-by-step trace", "Top evidence IDs", "Ops endpoints: reindex/reset"]),
]

for x,y,w,title_txt,items in panels:
    b = slide.shapes.add_shape(1, Inches(x), Inches(y), Inches(w), Inches(1.25))
    b.fill.solid(); b.fill.fore_color.rgb = white
    b.line.color.rgb = border
    tf = slide.shapes.add_textbox(Inches(x+0.08), Inches(y+0.08), Inches(w-0.16), Inches(1.1)).text_frame
    tf.clear()
    p1 = tf.paragraphs[0]
    p1.text = title_txt
    p1.font.size = Pt(11)
    p1.font.bold = True
    p1.font.color.rgb = blue
    for it in items:
        p = tf.add_paragraph()
        p.text = f"- {it}"
        p.font.size = Pt(9)
        p.font.color.rgb = text

# Footer
foot = slide.shapes.add_textbox(Inches(0.4), Inches(7.13), Inches(12.5), Inches(0.25)).text_frame
foot.clear()
fp = foot.paragraphs[0]
fp.text = "Architecture intent: Evidence-first RCA recommendations with transparent confidence and operational controls."
fp.font.size = Pt(10)
fp.font.color.rgb = muted

prs.save(out_path)
print(out_path)
