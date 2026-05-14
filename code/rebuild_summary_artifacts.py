#!/usr/bin/env python3
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
FIG = ROOT / 'figures'
DATA = ROOT / 'data' / 'summary'
FIG.mkdir(exist_ok=True)

# Signal availability
s = pd.read_csv(DATA / 'signal_availability.csv')
fig, ax = plt.subplots(figsize=(7, 4.2))
ax.bar(range(len(s)), s['events'])
ax.set_xticks(range(len(s)))
ax.set_xticklabels(['All rating events', 'Events with\nglobal product prior', 'Events with exact\ntrusted-neighbor signal'])
ax.set_ylabel('Rating events')
ax.set_title('Information-signal availability')
ax.spines[['top','right']].set_visible(False)
fig.tight_layout()
fig.savefig(FIG / 'fig_signal_availability.pdf')
plt.close(fig)

# Global bins
g = pd.read_csv(DATA / 'global_signal_bins.csv')
fig, ax = plt.subplots(figsize=(6.5,4.2))
ax.plot(g['bin'], g['mean_rating'], marker='o')
ax.set_xlabel('Global product-history bin')
ax.set_ylabel('Mean subsequent rating')
ax.set_title('Mean rating by global-signal bin')
ax.set_xticks(g['bin'])
ax.spines[['top','right']].set_visible(False)
fig.tight_layout()
fig.savefig(FIG / 'fig_global_signal_bins.pdf')
plt.close(fig)

# Trusted signal deciles
t = pd.read_csv(DATA / 'trusted_signal_deciles.csv')
fig, ax = plt.subplots(figsize=(6.5,4.2))
ax.plot(t['decile'], t['mean_rating'], marker='o')
ax.set_xlabel('Trusted-neighbor signal decile')
ax.set_ylabel('Mean subsequent rating')
ax.set_title('Mean rating by trusted-signal decile')
ax.set_xticks(t['decile'])
ax.spines[['top','right']].set_visible(False)
fig.tight_layout()
fig.savefig(FIG / 'fig_trusted_signal_deciles.pdf')
plt.close(fig)

# Trust coefficients horizontal with 95% CI
c = pd.read_csv(DATA / 'trust_coefficients.csv')
y = range(len(c))
fig, ax = plt.subplots(figsize=(7,4.4))
ax.errorbar(c['coef'], y, xerr=1.96*c['se'], fmt='o', capsize=3)
ax.axvline(0, linewidth=1)
ax.set_yticks(y)
ax.set_yticklabels(c['term'])
ax.invert_yaxis()
ax.set_xlabel('Logit coefficient with 95 percent interval')
ax.set_title('Trust-formation coefficients: precision proxies versus innovation')
ax.spines[['top','right']].set_visible(False)
fig.tight_layout()
fig.savefig(FIG / 'fig_trust_coefficients.pdf')
plt.close(fig)
