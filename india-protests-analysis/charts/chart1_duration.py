import matplotlib.pyplot as plt

plt.rcParams['font.family'] = 'sans-serif'
plt.rcParams['font.sans-serif'] = ['DejaVu Sans']

brackets = ['Short\n(0-30 days)', 'Medium\n(1-6 months)', 'Long\n(6mo-2yr)', 'Very Long\n(2+ years)']
success_rate = [50.0, 33.3, 37.5, 50.0]
cases = [4, 9, 8, 14]

fig, ax = plt.subplots(figsize=(9, 5.5))

accent = '#C41E3A'
bg_bar = '#1a1a2e'

bars = ax.bar(brackets, success_rate, color=bg_bar, width=0.55, zorder=3)
bars[0].set_color(accent)
bars[3].set_color(accent)

for bar, rate, n in zip(bars, success_rate, cases):
    ax.text(bar.get_x() + bar.get_width()/2, rate + 1.5, f'{rate}%',
             ha='center', fontsize=13, fontweight='bold', color='#1a1a2e')
    ax.text(bar.get_x() + bar.get_width()/2, -4.5, f'n={n}',
             ha='center', fontsize=9, color='#666666')

ax.set_ylim(0, 62)
ax.set_ylabel('Full Success Rate (%)', fontsize=11, color='#333333')
ax.set_title('Does Staying Out Longer Actually Help?', fontsize=15, fontweight='bold',
             color='#1a1a2e', pad=15, loc='left')
ax.text(0, 1.02, 'Protest duration vs. full success rate — a U-shape, not a straight line',
         transform=ax.transAxes, fontsize=10.5, color='#666666', style='italic')

ax.spines['top'].set_visible(False)
ax.spines['right'].set_visible(False)
ax.spines['left'].set_visible(False)
ax.tick_params(left=False)
ax.set_yticks([])
ax.grid(False)

fig.text(0.99, 0.01, 'The Data Desk — India Protests Project | n=35 historical cases, 1947-2026',
          ha='right', fontsize=8, color='#999999', style='italic')

plt.tight_layout(rect=[0, 0.03, 1, 1])
plt.savefig('duration_vs_success.png', dpi=200, bbox_inches='tight', facecolor='white')
print("Chart 1 saved")
