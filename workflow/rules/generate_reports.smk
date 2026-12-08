rule multimodal_withinsubj_wholewm_desc_stats:
    input:
        dwi="data/derivatives/dwi_stats.pickle",
        ihmt="data/derivatives/ihmt_stats.pickle",
        mp2rage="data/derivatives/MP2RAGE_stats.pickle",
        qMT="data/derivatives/qMT_stats.pickle",
        QSM="data/derivatives/QSM_stats.pickle"
    output:
        "data/derivatives/multimodal_withinsubj_wholewm_desc_stats.csv" 
    conda:
        "../envs/stats_plots.yaml"
    log:
        "logs/multimodal_withinsubj_wholewm_desc_stats.ipynb"
    notebook:
        "../notebooks/multimodal_withinsubj_wholewm_desc_stats.py.ipynb"


rule view_wholewm_desc_stats_datavzrd:
    input:
        config="config/datavzrd_wholewm_desc_stats.yaml",
        desc_stats="data/derivatives/multimodal_withinsubj_wholewm_desc_stats.csv",
    output:
        report(
            directory("reports/tables/wholewm"),
            htmlindex="index.html",
            caption="report/wholewm.rst",
            category="Tables",
            labels={"table": "Whole White Matter Descriptive Statistics"},
        ),
    log:
            "logs/datavzrd.log"
    wrapper:
            "v9.16.0/utils/datavzrd"


rule wm90percent_lobes_desc_stats:
    input:
       "data/derivatives/{modality}_stats.pickle"
    output:
        "data/derivatives/{modality}_wm90percent_lobes_desc_stats.csv" 
    conda:
        "../envs/stats_plots.yaml"
    log:
        "logs/{modality}_wm90percent_lobes_desc_stats.ipynb"
    notebook:
        "../notebooks/wm90percent_lobes_desc_stats.py.ipynb"


rule ihmt_b1corr_test_retest:
    input:
        "data/derivatives/ihmt_stats.pickle"
    output:
        vref="data/derivatives/ihmt_vref100vs80.csv",
        b1corr="data/derivatives/ihmt_b1corr_vs_uncorr.csv",
        sym="data/derivatives/ihmt_rightleft_symmetry.csv"
    conda:
        "../envs/stats_plots.yaml"
    log:
        "logs/ihmt_b1corr_test_retest.py.ipynb"
    notebook:
        "../notebooks/ihmt_b1corr_test_retest.py.ipynb"


rule view_ihmt_stats_datavzrd:
    input:
        config="config/datavzrd_ihmt.yaml",
        desc_stats="data/derivatives/ihmt_wm90percent_lobes_desc_stats.csv",
        vref_stats="data/derivatives/ihmt_vref100vs80.csv",
        b1corr_stats="data/derivatives/ihmt_b1corr_vs_uncorr.csv",
        sym_stats="data/derivatives/ihmt_rightleft_symmetry.csv"
    output:
        report(
            directory("reports/tables/ihmt"),
            htmlindex="index.html",
            caption="report/ihmt.rst",
            category="Tables",
            labels={"table": "ihMT"},
        ),
    log:
            "logs/datavzrd.log"
    wrapper:
            "v9.16.0/utils/datavzrd"


rule brainsmash_mask_withinsubject:
    input:
        aparc_aseg = aparc_aseg_first_acq_freesurfer,
    output:
        mask = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/mask.nii.gz",
        coordinates = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/coordinates.txt",
        distmat = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/distmat.npy",
        index = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/index.npy",
    conda:
        "../envs/stats_plots.yaml"
    log:
        "logs/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/coord_dist_extraction.py.ipynb"
    notebook:
        "../notebooks/brainsmash_mask_memmap.py.ipynb"

rule brainsmash_withinsubject:
    input:
        mask = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/mask.nii.gz",
        coordinates = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/coordinates.txt",
        distmat = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/distmat.npy",
        index = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/index.npy",
        mp2rage = "data/derivatives/{field_strength}/MP2RAGE_R1map_b1corr_coreg.done",
        ihmt = "data/derivatives/{field_strength}/ihmt/ihmt_to_freesurfer.done",
        qMT = "data/derivatives/{field_strength}/qMT/qMT_to_freesurfer.done",
        dwi = "data/derivatives/{field_strength}/dwi/dwi_to_freesurfer.done",
        qsm = "data/derivatives/{field_strength}/QSM/derivatives/qsmxt/QSM_to_freesurfer.done",
    output:
        "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/pairwise_corr_heatmap.png",
    conda:
        "../envs/stats_plots.yaml"
    log:
        "logs/{field_strength}/brainsmash/sub-{subject}/ses-{session}/{ROI}/brainsmash_withinsubject_pairwise_corr.py.ipynb"
    notebook:
        "../notebooks/brainsmash_withinsubject.py.ipynb"

# rule brainsmash_withinsubject:
#     input:
#         R1map_b1corr = "data/derivatives/{field_strength}/MP2RAGE/sub-{subject}/ses-{session}/acq-{mp2rage_params}/coreg/sub-{subject}_ses-{session}_acq-{mp2rage_params}_R1map_b1corr_coreg.nii.gz",
#         aparc_aseg = "data/derivatives/{field_strength}/freesurfer/sub-{subject}_ses-{session}_acq-{mp2rage_params}/mri/aparc+aseg.nii.gz",
#         qMT_to_FS_done = "data/derivatives/{field_strength}/qMT/sub-{subject}/ses-{session}/acq-{qMT_params}/reg2MP2RAGE/sub-{subject}_ses-{session}_acq-{qMT_params}_applyreg2FS{mp2rage_params}.done",
#         dwi_to_FS_done = "data/derivatives/{field_strength}/dwi/sub-{subject}/ses-{session}/acq-DWI{dwi_params}/reg2MP2RAGE/sub-{subject}_ses-{session}_acq-DWI{dwi_params}_applyreg2FS{mp2rage_params}.done",
#         ihmt_to_FS_done = "data/derivatives/{field_strength}/ihmt/sub-{subject}/ses-{session}/acq-{ihmt_params}/reg2MP2RAGE/sub-{subject}_ses-{session}_acq-{ihmt_params}_applyreg2FS{mp2rage_params}.done",
#         qsm_to_FS_done = "data/derivatives/{field_strength}/QSM/derivatives/qsmxt/sub-{subject}/ses-{session}/anat/reg2MP2RAGE/sub-{subject}_ses-{session}_acq-{qMT_params}_applyreg2FS{mp2rage_params}.done",
#         # "data/derivatives/3T/MP2RAGE_R1map_b1corr_coreg.done"
#     output:
#         coordinates_cc_anterior = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/cc_anterior/sub-{subject}_ses-{session}_coordinates_cc_anterior.txt",
#         coordinates_caudate = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/caudate/sub-{subject}_ses-{session}_coordinates_caudate.txt",
#         mp2rage_r1_cc_anterior = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/cc_anterior/sub-{subject}_ses-{session}_acq-{mp2rage_params}_R1map_b1corr_cc_anterior.txt",
#         mp2rage_r1_caudate = "data/derivatives/{field_strength}/brainsmash/sub-{subject}/ses-{session}/caudate/sub-{subject}_ses-{session}_acq-{mp2rage_params}_R1map_b1corr_caudate.txt",
#         # "data/derivatives/brainsmash_pearson.csv"
#     conda:
#         "../envs/stats_plots.yaml"
#     log:
#         "logs/brainsmash_pearson.py.ipynb"
#     notebook:
#         "../notebooks/brainsmash.py.ipynb"
    