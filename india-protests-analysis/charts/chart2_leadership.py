import matplotlib.pyplot as plt

plt.rcParams['font.family'] = 'sans-serif'
plt.rcParams['font.sans-serif'] = ['DejaVu Sans']

categories = [
    'Organized\nParty/Political Front',
    'Spontaneous/\nLeaderless',
    'Organized Movement/\nCivil Society',
    'Individual Leader\n(Hunger Strike/Fast)',
    'Individual Leader/\nFigurehead (non-fast)'
]
success_rate = [83.3, 57.1, 38.5, 25.0, 0.0]
cases = [6, 7, 13, 4, 5]

fig, ax = plt.subplots(figsize=(9, 6.5))

bg_bar = '#1a1a2e'
highlight = '#C41E3A'

colors = [bg_bar, bg_bar, bg_bar, highlight, highlight]

y_pos = range(len(categories))
bars = ax.barh(y_pos, success_rate, color=colors, height=0.6, zorder=3)

for i, (bar, rate, n) in enumerate(zip(bars, success_rate, cases)):
    ax.text(rate + 2, bar.get_y() + bar.get_height()/2, f'{rate}%  (n={n})',
             va='center', fontsize=11, fontweight='bold', color='#1a1a2e')

ax.set_yticks(y_pos)
ax.set_yticklabels(categories, fontsize=10.5)
ax.invert_yaxis()
ax.set_xlim(0, 100)
ax.set_xlabel('Full Success Rate (%)', fontsize=11, color='#333333')
ax.set_title("Who Leads a Protest Shapes Whether It Wins", fontsize=15, fontweight='bold',
             color='#1a1a2e', pad=15, loc='left')
ax.text(0, 1.05, "Wangchuk's solo hunger-strike tactic sits in the weakest-performing leadership bracket",
         transform=ax.transAxes, fontsize=10.5, color='#666666', style='italic')

ax.spines['top'].set_visible(False)
ax.spines['right'].set_visible(False)
ax.spines['left'].set_visible(False)
ax.tick_params(bottom=False)
ax.set_xticks([])
ax.grid(False)

fig.text(0.99, 0.01, 'The Data Desk — India Protests Project | n=35 historical cases, 1947-2026',
          ha='right', fontsize=8, color='#999999', style='italic')

plt.tight_layout(rect=[0, 0.03, 1, 1])
plt.savefig('leadership_vs_success.png', dpi=200, bbox_inches='tight', facecolor='white')
print("Chart 2 saved")
