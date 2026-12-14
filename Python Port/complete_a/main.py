import scipy as sp
import scipy.io.wavfile as wavfile
import scipy.fft as ftform
import numpy as np
import matplotlib.pyplot as plt
import math;
import shorttimetransforms as stft;
import phasevocoder as pv;

def compute_hannwindow(size):
    out = np.zeros((1000, 1))
    for n in range(0, len(out)):
        out[n, 0] = (math.cos( ((2*math.pi)/size) * (n - (size/2)) ) + 1)/2 ;
    return out
        
hann = compute_hannwindow(1000);


samprate, data = wavfile.read("tetosamps/ka.wav");
data = np.array(data)/(2**15);
print("Loaded wavfile.")


mag, ang = stft.take(data, 1000, hann);

# CHANGE THIS VARIABLE HERE. THIS IS THE VARIABLE WHICH CONTROLS PITCH OUTPUT.
pitchshift = 2;

nmag, nang = pv.execute(mag, ang, 44100, pitchshift);

output = stft.invert(nmag, nang);

wavfile.write("output.wav", round(44100*pitchshift), output);