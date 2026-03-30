from pycisTopic.lda_models import run_cgs_models_mallet
import os, pickle

# Update MALLET memory
os.environ['MALLET_MEMORY'] = '128G'

# Set paths
out_dir = "/scratch/hc1063/TP_data_scenicplus/outs_TP"
mallet_path = "/scratch/hc1063/TP_data_scenicplus/Mallet-202108/bin/mallet"
tmp_path = "/scratch/hc1063/TP_data_scenicplus/ray_spill/mallet/tutorial"
os.makedirs(tmp_path, exist_ok=True)

# Manually define the path to Java for this notebook kernel
os.environ['JAVA_HOME'] = '/opt/sw/packages/openjdk/11.0.18'
os.environ['PATH'] = os.environ['JAVA_HOME'] + '/bin:' + os.environ['PATH']

with open(os.path.join(out_dir, "cistopic_obj.pkl"), "rb") as f:
    cistopic_obj = pickle.load(f)

# Run MALLET topic models
models = run_cgs_models_mallet(
    cistopic_obj,  # the object without doublets
    n_topics=[2, 5, 10, 15, 20, 25, 30, 35, 40, 45, 50],
    n_cpu=8,
    n_iter=500,
    random_state=555,
    alpha=50,
    alpha_by_topic=True,
    eta=0.1,
    eta_by_topic=False,
    tmp_path=tmp_path,
    save_path=tmp_path,
    mallet_path=mallet_path,
)

# Save models
with open(os.path.join(out_dir, "models.pkl"), "wb") as f:
    pickle.dump(models, f)
