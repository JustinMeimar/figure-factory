out_dir := "out"
typst_args := "--root ."

# Build a single figure: just build fa4_dataflow
build name:
    mkdir -p {{out_dir}}
    typst compile {{typst_args}} figures/{{name}}.typ {{out_dir}}/{{name}}.pdf

# Build all figures
all:
    mkdir -p {{out_dir}}
    for f in figures/*.typ; do \
        name=$(basename "$f" .typ); \
        typst compile {{typst_args}} "$f" {{out_dir}}/"$name".pdf; \
    done

# Build and convert to PNG
png name dpi="200":
    mkdir -p {{out_dir}}
    typst compile {{typst_args}} figures/{{name}}.typ {{out_dir}}/{{name}}.pdf
    pdftoppm -png -r {{dpi}} {{out_dir}}/{{name}}.pdf {{out_dir}}/{{name}}
    mv {{out_dir}}/{{name}}-1.png {{out_dir}}/{{name}}.png

# Build all as PNG
all-png dpi="200":
    mkdir -p {{out_dir}}
    for f in figures/*.typ; do \
        name=$(basename "$f" .typ); \
        typst compile {{typst_args}} "$f" {{out_dir}}/"$name".pdf; \
        pdftoppm -png -r {{dpi}} {{out_dir}}/"$name".pdf {{out_dir}}/"$name"; \
        mv {{out_dir}}/"$name"-1.png {{out_dir}}/"$name".png; \
    done

# Build and convert to SVG
svg name:
    mkdir -p {{out_dir}}
    typst compile {{typst_args}} figures/{{name}}.typ {{out_dir}}/{{name}}.svg

# Watch a figure for changes
watch name:
    typst watch {{typst_args}} figures/{{name}}.typ {{out_dir}}/{{name}}.pdf

# List available figures
list:
    @ls figures/*.typ | sed 's|figures/||;s|\.typ||'

# Clean build artifacts
clean:
    rm -rf {{out_dir}}
