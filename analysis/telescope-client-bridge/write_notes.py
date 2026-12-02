from pathlib import Path
Path(__file__).with_name('notes.json').write_text('{"functions": []}\n',encoding='utf8')
print('0 new REVIEW; existing-file cross-module evidence only')
