Many text fields in [PanelApp] may contain white spaces at the beginning or at the end.
Generally it is important to find those values and correct them.

Whites at the beginning or at the end are particularly problematic in fields containing ID values 
as they may break matching across different tables or databases.

The function `paNeedsTrim` in the `panelappR` library
is devised to spot such elements in [PanelApp] which need some trimming.
`paNeedsTrim` basically filters out the the properly formatted data,
and returns the subset of rows in the tables of the `pad` list which need
trimming in some of their columns.

`paNeedsTrim` returns text formatted tables where the text has been wrapped around double quotes.
Thus it should be easier to spot the untrimmed values.


```r
nt <- paNeedsTrim (pad)

for (ta in names (nt)) {
    cat ("\n====================", ta, "====================\n")
    tabla <- nt[[ta]]
    if (nrow (tabla) > 0) {
        print (head (tabla))
    }
}
```

```
# 
# ==================== panels ====================
# 
# ==================== disorders ====================
#                                                          Panel_Name
# 1 "Paediatric congenital malformation-dysmorphism-tumour syndromes"
#                                                   Relevant_disorders
# 1 "Paediatric congenital malformation-dysmorphism-tumour syndromes "
# 
# ==================== genes ====================
#                    Panel_Name GeneSymbol LevelOfConfidence Penetrance
# 1         "Hereditary ataxia"   "TUBB4A"    "HighEvidence" "Complete"
# 2         "Hereditary ataxia"   "ELOVL5"     "LowEvidence" "Complete"
# 3         "Hereditary ataxia"    "NAGLU"     "LowEvidence" "Complete"
# 4 "Primary ciliary disorders"    "DNAH1"     "LowEvidence" "Complete"
#             ModeOfInheritance
# 1               "monoallelic"
# 2               "monoallelic"
# 3 "monoallelic_and_biallelic"
# 4                 "biallelic"
#                                 ModeOfPathogenicity
# 1 "Other - please provide details in the comments "
# 2 "Other - please provide details in the comments "
# 3 "Other - please provide details in the comments "
# 4 "Other - please provide details in the comments "
# 
# ==================== evidences ====================
#                                                                         Panel_Name
# 1                             "Amyotrophic lateral sclerosis/motor neuron disease"
# 2                             "Amyotrophic lateral sclerosis/motor neuron disease"
# 3    "Beckwith-Wiedemann syndrome (BWS) and other congenital overgrowth disorders"
# 4 "Early onset dementia (encompassing fronto-temporal dementia and prion disease)"
# 5 "Early onset dementia (encompassing fronto-temporal dementia and prion disease)"
# 6                                          "Intracerebral calcification disorders"
#   GeneSymbol                                          Evidences
# 1  "C9orf72"     " Eligibility statement prior genetic testing"
# 2     "SOD1"     " Eligibility statement prior genetic testing"
# 3     "OFD1"                             " Expert Review Green"
# 4  "C9orf72" " Illumina TruGenome Clinical Sequencing Services"
# 5  "C9orf72"                                           " UKGTN"
# 6 "RNASEH2B"     " Eligibility statement prior genetic testing"
# 
# ==================== publications ====================
#                        Panel_Name GeneSymbol Publications
# 1               "Agranulocytosis"     "TCN2"  " 18956255"
# 2               "Agranulocytosis"     "TCN2"  " 20352340"
# 3               "Agranulocytosis"     "TCN2"   " 7849710"
# 4               "Agranulocytosis"     "TCN2"   " 7980584"
# 5 "A- or hypo-gammaglobulinaemia"    "NFKB2"  " 24888602"
# 6 "A- or hypo-gammaglobulinaemia"    "NFKB2"  " 25237204"
# 
# ==================== phenotypes ====================
#                                             Panel_Name GeneSymbol
# 1 "Amyotrophic lateral sclerosis/motor neuron disease"     "NEFH"
# 2 "Amyotrophic lateral sclerosis/motor neuron disease"  "SLC52A3"
# 3 "Amyotrophic lateral sclerosis/motor neuron disease"     "TBK1"
# 4                      "A- or hypo-gammaglobulinaemia"    "NFKB2"
# 5                      "A- or hypo-gammaglobulinaemia"    "NFKB2"
# 6                      "A- or hypo-gammaglobulinaemia"    "TTC37"
#                                                 Phenotypes
# 1 "susceptibility to amyotrophic lateral sclerosis (ALS) "
# 2                                  " Fazio-Londe disease "
# 3                              " fronto-temporal dementia"
# 4                         " central adrenal insufficiency"
# 5                                  " immune dysregulation"
# 6                                " hypogammaglobulinaemia"
# 
# ==================== ensembl ====================
```

