from pathlib import Path
P=Path(__file__).resolve().parent
(P/'notes.json').write_text('{\n  \"functions\": []\n}\n',encoding='utf8',newline='\n')
print('No new REVIEW cards: scoped PostThink supplement only')
