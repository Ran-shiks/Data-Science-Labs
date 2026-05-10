#
#       Feedforward neural network for binary classification -
#
#
#       Software is distributed without any warranty;
#       bugs should be reported to antonio.pecchia@unisannio.it
#

import matplotlib as mpl
import pandas as pd
import tensorflow as tf

mpl.use('TkAgg')
import matplotlib.pyplot as plt
from keras.models import Model
from keras.layers import Input, Dense, Activation
from keras import initializers

tf.keras.utils.set_random_seed(1)

class FeedforwardNN():
    def __init__(self, input_dim):

        input_layer = Input(shape=(input_dim,))
        layer = Dense(2, activation='tanh', kernel_initializer=initializers.RandomNormal())(input_layer)
        output_layer = Activation(activation='softmax')(layer)

        self.classifier = Model(inputs=input_layer, outputs=output_layer)

    def summary(self, ):
        self.classifier.summary()


    def train(self, x, y):

        e = 5
        b = 2048
        v = 0.1

        self.classifier.compile(optimizer='rmsprop', loss='categorical_crossentropy')
        history = self.classifier.fit(x, y, epochs=e, batch_size=b, validation_split=v, shuffle=True, verbose=2)

        # -----------------------------------------------#
        #           instructor-provided code            #
        # -----------------------------------------------#
        '''
        plt.plot(history.history['loss'])
        plt.plot(history.history['val_loss'])
        plt.title('model loss')
        plt.ylabel('loss')
        plt.xlabel('epoch')
        plt.legend(['training', 'validation'], loc='upper right')
        plt.show()
        '''
        df_history = pd.DataFrame(history.history)
        return df_history

    def predict(self, x_evaluation):
        prediction = self.classifier.predict(x_evaluation)
        outcome = prediction[:, 0] > prediction[:, 1]
        return outcome
        # print(prediction)
