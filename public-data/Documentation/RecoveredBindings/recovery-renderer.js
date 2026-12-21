// Load after recovery.js. Use renderRecoveryEvidence(article, declaringTypePath, methodName).
// Entries always retain their original catalog's status and note.
window.renderRecoveryEvidence = function (container, owner, name) {
    const entries = window.sdkRecovery?.[owner]?.[name] || [];
    if (!entries.length) return;
    const details = document.createElement('details');
    details.className = 'recovery-evidence';
    const summary = document.createElement('summary');
    summary.textContent = 'Native evidence (' + entries.length + ')';
    details.append(summary);
    for (const entry of entries) {
        const section = document.createElement('div');
        section.className = 'recovery-entry';
        const title = document.createElement('div');
        const strong = document.createElement('strong');
        strong.textContent = entry.catalog + ' · ' + entry.status;
        title.append(strong);
        if (entry.vector_test) {
            const sample = document.createElement('span');
            sample.textContent = ' · Offline value comparison';
            title.append(sample);
        }
        section.append(title);
        if (entry.note) {
            const note = document.createElement('p');
            note.textContent = entry.note;
            section.append(note);
        }
        const open = document.createElement('a');
        open.href = entry.url;
        open.textContent = entry.catalog === 'Native522' ? 'Open method evidence' :
            entry.catalog === 'NativeBlueprints' && entry.url.includes('/reference/') ?
            'Open class evidence · search for ' + name : 'Open catalog · search for ' + name;
        section.append(open);
        if (entry.source_exists) {
            const source = document.createElement('a');
            source.href = '../../' + entry.source;
            source.textContent = 'SDK source' + (entry.line ? ' · line ' + entry.line : '');
            section.append(document.createTextNode(' · '), source);
        }
        details.append(section);
    }
    container.append(details);
};
