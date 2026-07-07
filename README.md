# Conversion Signals — Digital Marketing Analytics

An end-to-end data analytics project: predicting customer conversion from digital marketing
campaign data using **Python, SQL, and machine learning**, with a custom-built showcase website.

**Question:** Which campaigns and customers drive conversions and can conversion be predicted?
**Data:** 8,000 customers × 20 features (ad spend, channel, campaign type, engagement, demographics).

## Key findings

1. **Campaign type is the strongest lever** "Conversion" campaigns convert at ~93% vs ~85% for others.
2. **Channels are nearly flat** The real difference is cost per conversion, not conversion rate.
3. **Age barely matters** A useful negative finding.
4. **Engagement behavior predicts conversion**; demographics barely do (confirmed by SQL and the model).
5. **Accuracy misleads on imbalanced data** The higher-accuracy model was worse at the useful task;
   recall and ROC-AUC revealed the truth.

## Project structure

```
├── notebook/    Jupyter notebook, the full analysis, start to finish
├── sql/         Standalone SQL queries + feature importance output
├── data/        Source dataset
├── images/      Generated charts
└── website/     Showcase site (index.html), deployable to GitHub Pages
```

## Run it

```bash
pip install -r requirements.txt
jupyter notebook notebook/marketing_conversion_analysis.ipynb
```

## View the website

Open `website/index.html` in a browser.

## Tech stack

Python · pandas · scikit-learn · pandasql · Matplotlib · seaborn · HTML/CSS
