#
#       Main program to train / validate / test the models
#
#       Software is distributed without any warranty;
#       bugs should be reported to antonio.pecchia@unisannio.it
#


from utils import transformData, evaluatePerformance
from AutoEncoder import AutoEncoder

train = '/Users/izzofrancesco/PycharmProjects/datascience/esercitazione/HomeworkFFNN/hw4Data/TRAIN.csv'
validation = '/Users/izzofrancesco/PycharmProjects/datascience/esercitazione/HomeworkFFNN/hw4Data/VALIDATION.csv'
test = '/Users/izzofrancesco/PycharmProjects/datascience/esercitazione/HomeworkFFNN/hw4Data/TEST.csv'
trainAE = '/Users/izzofrancesco/PycharmProjects/datascience/esercitazione/HomeworkFFNN/hw4Data/TRAIN_AE.csv'



X_tr, Y_tr, L_tr, X_val, Y_val, L_val, X_te, Y_te, L_te = transformData(trainAE , validation, test)


print("training " + str(X_tr.shape) + ";" + str(X_tr.shape))
print("training " + str(Y_val.shape) + ";" + str(Y_tr.shape))

input_dim = X_tr.shape[1]


'''
# librerie
import itertools
import pandas as pd

# Definizione dei valori possibili per ogni parametro
activation_functions = ['relu', 'tanh', 'sigmoid', 'elu']
multipliers = [ 2, 4, 6, 8]
epochs = [ 30, 50, 80]
batch_sizes = [32, 64, 128]
validation_splits = [ 0.1, 0.2]
optimizers = ['sgd', 'adam', 'rmsprop', 'adagrad', 'adadelta', 'nadam']
loss_functions = ['mean_squared_error']

# Prodotto cartesiano di tutte le combinazioni
combinations = list(itertools.product(
    activation_functions,
    multipliers,
    epochs,
    batch_sizes,
    validation_splits,
    optimizers,
    loss_functions
))
# soglia finale
fine = 2300

print(f"Numero totale di combinazioni: {len(combinations)}\n")
result = pd.DataFrame(columns=['iteration','Activation', 'Multiplier', 'Epochs', 'Batch Size', 'Validation Split', 'Optimizer', 'Loss', 'recall', 'precision', 'f1', 'fpr','DoS GoldenEye','DoS Hulk','DoS Slowhttptest','DoS Slowloris'])
for i, (act_fn, mult, ep, bs, val_split, opt, loss) in enumerate(combinations):
    print(f"Combinazione {i + 1}:")
    print(f"  Activation: {act_fn}, Multiplier: {mult}, Epochs: {ep}, "
          f"Batch Size: {bs}, Validation Split: {val_split}, "
          f"Optimizer: {opt}, Loss: {loss}")
    ids = AutoEncoder(input_dim=input_dim, activationfunction=act_fn, molt= mult, epoch= ep, batch_size = bs, validation_split=val_split, optimizer=opt, loss=loss )
    ids.train(X_tr, X_tr)
    outcome = ids.predict(X_val)
    recall, precision, f1, fpr, results = evaluatePerformance(outcome, L_val)

    if 0.045 >= fpr:
        print("FPR è valido:", fpr)

        new_row = {
            'iteration': i,
            'Activation': act_fn,
            'Multiplier': mult,
            'Epochs': ep,
            'Batch Size': bs,
            'Validation Split': val_split,
            'Optimizer': opt,
            'Loss': loss,
            'recall': recall,
            'precision': precision,
            'f1': f1,
            'fpr': fpr,
            'DoS GoldenEye': results['DoS GoldenEye']['TPR'],
            'DoS Hulk': results['DoS Hulk']['TPR'],
            'DoS Slowhttptest': results['DoS Slowhttptest']['TPR'],
            'DoS Slowloris': results['DoS Slowloris']['TPR']
        }

        result.loc[len(result)] = new_row
    if i == fine:
        break

result.to_csv('resultAE.csv')
'''

batch_sizes = [16,32, 64]
optimizers = ['sgd', 'adam', 'rmsprop']


ids = AutoEncoder(input_dim=input_dim, activation="tanh", molt= 8, epoch= 50, batch_size = 64, validation_split=0.2, optimizer='adam', loss="mean_squared_error")
ids.train(X_tr, X_tr, 'primotrainT')
outcome = ids.predict(X_val)
evaluatePerformance(outcome, L_val)

ids.plot_reconstruction_error(X_val, L_val, namefig = 'primaT' )
outcome = ids.predict(X_te)
evaluatePerformance(outcome, L_te)
ids.plot_reconstruction_error(X_te, L_te, namefig ='dopoT' )
