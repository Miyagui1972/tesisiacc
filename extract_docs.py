import docx
from pptx import Presentation
import json

def extract_docx(file_path):
    """Extrae contenido de un archivo DOCX"""
    doc = docx.Document(file_path)
    content = []
    
    for para in doc.paragraphs:
        if para.text.strip():
            style = para.style.name
            content.append({
                'type': 'paragraph',
                'text': para.text,
                'style': style
            })
    
    # También extraer tablas
    for table in doc.tables:
        table_data = []
        for row in table.rows:
            row_data = [cell.text for cell in row.cells]
            table_data.append(row_data)
        content.append({
            'type': 'table',
            'data': table_data
        })
    
    return content

def extract_pptx(file_path):
    """Extrae contenido de un archivo PPTX"""
    prs = Presentation(file_path)
    slides_content = []
    
    for idx, slide in enumerate(prs.slides):
        slide_data = {
            'slide_number': idx + 1,
            'title': '',
            'content': []
        }
        
        for shape in slide.shapes:
            if hasattr(shape, "text") and shape.text.strip():
                if shape.has_text_frame:
                    # Check if it's a title
                    if hasattr(shape, 'is_placeholder') and shape.is_placeholder:
                        placeholders = [sp for sp in slide.shapes if sp.is_placeholder]
                        if placeholders and shape == placeholders[0]:
                            slide_data['title'] = shape.text
                            continue
                    
                    slide_data['content'].append(shape.text)
            
            # Check for tables
            if shape.has_table:
                table_data = []
                for row in shape.table.rows:
                    row_data = [cell.text for cell in row.cells]
                    table_data.append(row_data)
                slide_data['content'].append({
                    'type': 'table',
                    'data': table_data
                })
        
        slides_content.append(slide_data)
    
    return slides_content

# Extraer contenido de los archivos
print("Extrayendo EscuelaFutbolMANUAL.docx...")
manual_content = extract_docx('/home/ubuntu/Uploads/EscuelaFutbolMANUAL.docx')
with open('/home/ubuntu/manual_content.json', 'w', encoding='utf-8') as f:
    json.dump(manual_content, f, ensure_ascii=False, indent=2)

print("Extrayendo EscueladeFutbolRelaciones.pptx...")
relaciones_content = extract_pptx('/home/ubuntu/Uploads/EscueladeFutbolRelaciones.pptx')
with open('/home/ubuntu/relaciones_content.json', 'w', encoding='utf-8') as f:
    json.dump(relaciones_content, f, ensure_ascii=False, indent=2)

print("Extrayendo AnalysticsFutbolModeloSoftwareMVP.pptx...")
mvp_content = extract_pptx('/home/ubuntu/Uploads/AnalysticsFutbolModeloSoftwareMVP.pptx')
with open('/home/ubuntu/mvp_content.json', 'w', encoding='utf-8') as f:
    json.dump(mvp_content, f, ensure_ascii=False, indent=2)

print("Extracción completada!")
