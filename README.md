# Endogenous Trust and Social Learning in Review Networks

This project builds the empirical part of the chapter "Endogenous Trust and Social Learning in Review Networks." The empirical object is Epinions, where users choose whom to trust and those choices determine the public signals they observe.

## Data

The expected rating matrix is:

```text
(i, j, c, r, h, t)
```

where `i` is user id, `j` is product id, `c` is product category, `r` is rating, `h` is helpfulness, and `t` is the time bin.

The expected trust matrix is:

```text
(i, k, t)
```

where `i` is trustor, `k` is trustee, and `t` is the time when the trust link was established.

The preferred raw files for this chapter are `rating_with_timestamp.mat` and `epinion_trust_with_timestamp.mat`. The cleaning script prioritizes these timestamp MATLAB matrices before any text files. CSV/TXT loading remains only as a fallback.

## Raw Data Placement

Put raw Epinions files or extracted archive contents in:

```text
data/raw
```

If the data are in a `.zip` or `.rar` archive, extract them first. Julia can read extracted files recursively. On Windows, 7-Zip is the safest route for `.rar` archives:

```powershell
7z x epinions_with_timestamps_11.rar -o"C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw"
```

If `epinions_with_timestamps_11.rar` is already inside `data/raw`, run the same command from `data/raw` or pass the full archive path to 7-Zip. After extraction, `rating_with_timestamp.mat` and `epinion_trust_with_timestamp.mat` should be somewhere under `data/raw`.

The code warns when it sees archive files but does not assume that archive extraction tools are available from Julia.

## Instantiate

From the project root:

```powershell
julia --project=. scripts/00_instantiate.jl
```

If Windows application-control software blocks cached Julia compiled files, rerun with:

```powershell
julia --compiled-modules=no --project=. scripts/00_instantiate.jl
```

## Pilot Run

From the project root:

```powershell
julia --project=. run_pipeline.jl --pilot 100
```

or with explicit paths:

```powershell
julia --pkgimages=no --project=. run_pipeline.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --pilot 100 --overwrite
```

Pilot mode samples ego users only. Trustee rating histories are always taken from the full available rating file, so trusted-neighbor signals do not suffer from the pilot sparsity problem.

## Full Run

From the project root:

```powershell
julia --project=. run_pipeline.jl --full
```

or:

```powershell
julia --pkgimages=no --project=. run_pipeline.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --full --overwrite
```

To rebuild the full data, summary tables, and figures while leaving baseline regressions to a separate run, add `--skip-regressions`:

```powershell
julia --pkgimages=no --project=. run_pipeline.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --full --overwrite --skip-regressions
```

The trusted-neighbor signal and trust-formation panel are built by time bin and batches. Expensive intermediate outputs are saved under `data/intermediate`, and existing outputs are reused unless `--overwrite` is supplied.

## Full-Data Robustness Checks

The robustness layer tests helpfulness diagnostics, category complementarity, trust-formation robustness, rating-side trusted-signal alternatives, and writes an English report.

Run the full pipeline first, using the extracted timestamp MATLAB folder:

```powershell
julia --pkgimages=no --project=. run_pipeline.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --full --overwrite --skip-regressions
```

Then run:

```powershell
julia --pkgimages=no --project=. scripts\09_full_data_robustness_checks.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --neg-per-pos 5 --max-positive 0 --overwrite
```

If the uncapped run is too slow or memory intensive, use:

```powershell
julia --pkgimages=no --project=. scripts\09_full_data_robustness_checks.jl --root "C:\Users\mvsma\Videos\Thesis\Trust Network" --data "C:\Users\mvsma\Videos\Thesis\Trust Network\data\raw\epinions_with_timestamps_11" --neg-per-pos 5 --max-positive 100000 --overwrite
```

The robustness script rejects `--pilot`; it will not silently switch to a pilot sample.

## Outputs

`data/processed` contains cleaned canonical files and constructed panels:

- `ratings_clean.csv`
- `trust_clean.csv`
- `rating_event_panel.csv`
- `trust_formation_panel.csv`

`outputs/tables` contains CSV and LaTeX table fragments.

`outputs/figures` contains PNG and PDF figures.

`outputs/models` contains plain-text model logs.

`outputs/logs` contains the pipeline log.

## Interpretation

Pilot results validate data cleaning, signal construction, and the empirical workflow. Full-data results are needed for substantive inference.

The rating regressions are not causal peer-effect estimates because trust links are endogenous. The main economic test is whether trust formation loads on agreement, helpfulness, category overlap, and nonredundancy, as predicted by the model.

## Main Commands

```powershell
julia --project=. scripts/00_instantiate.jl
julia --project=. run_pipeline.jl --pilot 100
julia --project=. run_pipeline.jl --full
```
