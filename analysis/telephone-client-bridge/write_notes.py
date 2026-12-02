from pathlib import Path
Path(__file__).with_name('notes.json').write_text('{\n  \"functions\": []\n}\n',encoding='utf8')
