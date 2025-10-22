# Hybrid-Physics-AI-model-for-Cell-Growth-prediction-using-MATLAB

This repository contains a MATLAB implementation of a hybrid modeling framework combining a mechanistic logistic growth model with a neural network that learns residual dynamics. The project demonstrates how AI can complement theoretical biology models to improve predictive accuracy.

Project Overview

The mechanistic model is based on the logistic growth equation, representing idealized population dynamics.

Experimental-like noisy data is simulated by adding random perturbations to the true logistic growth, mimicking real-world measurement variability.

A neural network is trained to predict the residual difference between the physics model and the noisy data.

The hybrid model combines the logistic growth prediction with the AI-corrected residual, achieving higher accuracy than the physics-only model.

Features

Simulates cell/microbial growth with adjustable parameters (growth rate, carrying capacity, initial population).

Uses a small feedforward neural network to learn unmodeled biological dynamics.

Generates publication-style plots comparing experimental data, physics predictions, and hybrid predictions.

Computes performance metrics (RMSE, R²) to quantify model improvement.

Files

hybrid_growth.m : Main MATLAB script implementing the simulation, physics model, AI training, and hybrid predictions.

Hybrid_Physics_AI_CellGrowth.png : Visualization of results comparing physics, AI, and hybrid models.

hybrid_growth_workspace.mat : Optional MATLAB workspace saving trained network and model outputs.

Usage

Open hybrid_growth.m in MATLAB.

Adjust growth parameters if desired.

Run the script to generate hybrid predictions, plots, and metrics.

Significance

This project illustrates the integration of mechanistic modeling and AI, a key approach in modern computational biology, systems biology, and bioprocess optimization. It demonstrates how hybrid models can capture complex biological dynamics that pure physics-based models alone cannot, making it a strong example of interdisciplinary research in life sciences and computational modeling.

