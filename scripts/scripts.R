
############################################################
# Project: scRNA-seq Analysis Workshop
# Script: 00_install_packages.R
# Purpose:
#   Install the R and Bioconductor packages required for
#   Harvard's introductory single-cell RNA-seq workshop.
#
# Package management:
#   renv
############################################################

module load R/4.4.2
module load cmake3
module load fftw

# ----------------------------------------------------------
# 1. Install CRAN package manager dependencies
# ----------------------------------------------------------

# Install renv if it is not already available
if (!requireNamespace("renv", quietly = TRUE)) {
    install.packages("renv")
}

# Initialize renv if this project has not been initialized
# Run this section only once when setting up the project.
if (!file.exists("renv.lock")) {
    renv::init()
}


# ----------------------------------------------------------
# 2. Install CRAN packages
# ----------------------------------------------------------

cran_packages <- c(
    "Seurat",       # Core single-cell analysis framework
    "tidyverse",    # Data manipulation and visualization
    "patchwork",    # Combine multiple ggplot figures
    "sctransform",  # SCTransform normalization
    "SoupX",        # Ambient RNA contamination correction
    "cowplot",      # Plot arrangement and visualization
    "metap"         # Meta-analysis methods used in Part 2
)

# Identify packages that are not installed
missing_cran <- cran_packages[
    !vapply(cran_packages, requireNamespace,
            logical(1), quietly = TRUE)
    ]

# Install missing CRAN packages
if (length(missing_cran) > 0) {
    install.packages(missing_cran)
}


# ----------------------------------------------------------
# 3. Install Bioconductor packages
# ----------------------------------------------------------

# Install BiocManager if necessary
if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager")
}

bioc_packages <- c(
    "glmGamPoi",   # Efficient fitting for count models
    "scDblFinder", # Doublet detection
    "scater",      # Single-cell QC and visualization
    "SingleR",     # Reference-based cell type annotation
    "celldex",     # Reference datasets for SingleR
    "multtest"     # Multiple testing procedures
)

# Identify missing Bioconductor packages
missing_bioc <- bioc_packages[
    !vapply(bioc_packages, requireNamespace,
            logical(1), quietly = TRUE)
]

# Install missing Bioconductor packages
if (length(missing_bioc) > 0) {
    BiocManager::install(
        missing_bioc,
        ask = FALSE,
        update = FALSE
    )
}


# ----------------------------------------------------------
# 4. Verify package installation
# ----------------------------------------------------------

all_packages <- c(cran_packages, bioc_packages)

package_status <- data.frame(
    Package = all_packages,
    Installed = vapply(
        all_packages,
        requireNamespace,
        logical(1),
        quietly = TRUE
    )
)

print(package_status)

# Stop if any required package is missing
if (!all(package_status$Installed)) {
    stop("Some required packages were not installed successfully.")
}


# ----------------------------------------------------------
# 5. Record package versions
# ----------------------------------------------------------

# Save R session information for reproducibility
writeLines(
    capture.output(sessionInfo()),
    "docs/sessionInfo.txt"
)

# Record the installed package versions in renv.lock
renv::snapshot()

message("All workshop packages have been installed successfully!")






