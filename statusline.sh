#!/bin/bash
cat | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
except:
    print('(loading...)')
    sys.exit(0)

model = data.get('model', {}).get('display_name', '?')
cost = data.get('cost', {}).get('total_cost_usd', 0)
ctx = data.get('context_window', {}).get('used_percentage', 0)

rl = data.get('rate_limits', {})
h5 = rl.get('five_hour', {}).get('used_percentage')
d7 = rl.get('seven_day', {}).get('used_percentage')

parts = [model]
if cost: parts.append(f'Cost:\${cost:.2f}')
parts.append(f'Ctx:{ctx:.0f}%')
if h5 is not None: parts.append(f'5h-remain:{100-h5:.0f}%')
if d7 is not None: parts.append(f'7d-remain:{100-d7:.0f}%')

print(' | '.join(parts))
"
