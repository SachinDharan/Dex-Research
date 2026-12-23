"""Check the exported aggregate and origin rows without BigQuery."""
import csv
from collections import defaultdict, Counter
from datetime import date
from pathlib import Path

groups = defaultdict(dict)
source = Path(__file__).resolve().parents[2] / 'datasets/analysis/rolling_quadrants.csv'
with source.open() as f:
    for r in csv.DictReader(f):
        start, end = map(date.fromisoformat, (r['window_start'], r['window_end']))
        assert (end.year-start.year)*12 + end.month-start.month == 2
        key = r['platform_a'], r['platform_b'], end
        origin = r['first_platform'], r['first_type']
        assert origin == ('', '') or (origin[0] and origin[1] in ('U','E'))
        assert origin not in groups[key]
        counts = {q: int(r[q]) for q in ('uu','ee','ue','eu')}
        n = int(r['wallets'])
        assert n > 0 and sum(counts.values()) == n
        for q, count in counts.items():
            assert abs(float(r['pct_'+q])-100*count/n) <= 0.005001
        groups[key][origin] = counts

for key, rows in groups.items():
    total = rows.pop(('', ''))
    for q in total:
        assert total[q] == sum(row[q] for row in rows.values()), key
coverage = Counter((a,b) for a,b,end in groups)
assert len(coverage) == 6
print(len(groups), 'pair-windows verified', coverage)
