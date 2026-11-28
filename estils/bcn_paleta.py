"""BCN Checkpoint · Paleta i estil matplotlib/seaborn (només blaus).

Ús:
    from estils.bcn_paleta import aplica_estil_bcn, BCN_CAT
    aplica_estil_bcn()
"""
from cycler import cycler

BCN = {
    "blau": "#0533CD", "blau_fosc": "#021F80", "blau_menu": "#4E6ECC",
    "blau_cel": "#42A7D6", "blau_enllac": "#2EA3F2", "blau_clar": "#DCE4FB",
    "blau_pal": "#F2F5FE", "text": "#333333", "gris": "#666666", "gris_clar": "#E7E7E8",
}
BCN_CAT = [BCN[k] for k in ("blau", "blau_cel", "blau_fosc", "blau_enllac", "blau_menu", "blau_clar")]
BCN_SEQ = ["#DCE4FB", "#42A7D6", "#0533CD", "#021F80"]


def cmap_bcn():
    from matplotlib.colors import LinearSegmentedColormap
    return LinearSegmentedColormap.from_list("bcn", BCN_SEQ)


def aplica_estil_bcn():
    import matplotlib as mpl
    mpl.rcParams.update({
        "font.family": ["Open Sans", "DejaVu Sans"],
        "axes.prop_cycle": cycler(color=BCN_CAT),
        "axes.edgecolor": BCN["gris_clar"], "axes.labelcolor": BCN["text"],
        "axes.titlecolor": BCN["blau"], "axes.titleweight": "bold", "axes.titlesize": 14,
        "axes.titlelocation": "left", "axes.spines.top": False, "axes.spines.right": False,
        "axes.grid": True, "grid.color": BCN["gris_clar"], "grid.linewidth": .6,
        "xtick.color": BCN["gris"], "ytick.color": BCN["gris"],
        "legend.frameon": False, "figure.dpi": 150, "image.cmap": "Blues",
    })
