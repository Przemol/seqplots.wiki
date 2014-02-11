### 1) Adding the file: ###
* 'Problem with line N: "line_text" [internal_error]' - the import of feature file (GFF or BED) was not successful due to misformatted file. 
* 'Chromosome names provided in the file does not match ones defined in reference genome. INPUT: [chr3R, chr2L, chr2R, chr3L] GENOME: [chrI, chrII, chrIII, chrIV, chrV, ...]' - There are unexpected chromosome names in input file. Following genomes: Arabidopsis_thaliana, Caenorhabditis_elegans, Cyanidioschyzon_merolae, Drosophila_melanogaster, Homo_sapiens, Oryza_sativa, Populus_trichocarpa, Saccharomyces_cerevisiae and Zea_mays supports chromosome names remapping between different naming conventions, including AGPv2, ASM9120v1, Ensembl, JGI2_0, MSU6, NCBI, TAIR10 and UCSC. 
```
#!r
Problem with line N: "line_text" [internal_error]

```



but even after correction . These names are given in error. Remove GFF/BED lines corresponding to these chromosome(s) or upgrade the genome. Alternatively set genome to NA.

 