#314CA Mihail Miruna-Gabriela
#1. Numerical music
**stereo_to_mono.m**
Calculam vectorul coloana mono dupa matricea stereo cu sample linii si channels
coloane cu formula data in enunt.
**spectrogram.m**
Aflam nr de ferestre impartind lungimea semnalului la dimensiunea ferestrei si
definim matricea spectrogram. Intr un for luam toate ferestrele din signal si
le aplicam hanning dupa care le aplicam fft cu rezolutie dubla si le adaugam ca
coloana la spectrogram in modul si pastram doar jumatatea pozitiva. Apoi aflam
vectorul de timp si frecventa si ne asiguram ca e coloana.
#Plain Sound vs Plain Loop
Plain Loop are benzile verticale periodice e repetitiv si are o densitate mai mare
in spectrograma, in timp ce Plain Sound este o succesiune de impulsuri fara zgomot
de fundal sau ecou si cu frecvente mici. In plain loop(loop.wav) este un sunet
real cu mai mult zgomot de aceea fiind si spectrograma mai densa si frecventa mai mare.
Pentru Plain Sound(musiv1.csv) este transformat cu create sound care permtite 
doar strecurari ale sunetului anterior.
#Plain Sound vs High Pass Sound
High Pass Sound elementele de frecventa joasa sunt reduse si sunt vizibile doar 
cele de frecventa inalta. Filtrul high pass permite trecerea elementelor de
frecventa inalta si le a taiat pe cele joase conform cutoff freq, parametru al
functiei care aplic filtrul pe semnal.
#Reverb Sound vs Plain Sound
In reverb sound sunt frecventele cu amplitudini care dureaza mai mult timp conforn
benzile spre deosebite de Plain Sound unde erau mai bine delimitate in timp.
In plain sound se opresc brusc  iar in reverb sound acestea sunt vizibile pentru
o perioada de timp si scad din intensitate. Reverbul aplica ecou sunetului initial
si il intinde.
**oscillator.m**
aflam nr total de samples inmultind durata cu samplinh rate si calc vectorul
de timp de la 0 la dur cu pasul 1 / fs. stergem ultimul element pt ca vect
asa aiba n elemente si sa fie compatibil. Calculam sin_wave si apoi calc
nr de samples pe fiecare faza cu floor iar pt sustain scadem totalul
de samples pt a l afla. Apoo cream vectorii pt attack decay release si sustain
cu nr de sampleuri calculat cu valori intre intervale potrivite uniform.
Le concatenam pt a afla envelope si calculam x inmultind sin_wave cu envelope 
si il transpunem pt a fi vector coloana
**high_pass.m**
Calculam n si aplicam fft pe signal si il salvam in x. Costruim un vector
de frecventa si creem o masca plina de 1. Punem 0 in cazul in care pe poz i
frecventa este mai micca decat freq de cuttoff si aplicam simetric pt n - i + 1.
Aplicam masca pe vectorul x si aflam semnalul filtrat aplicand inversa lui fft
si apoi normalizam in final.
**apply_reverb.m**
Transpunem impulse response in mono ne asiguram ca e potrivit si aplicam fftconv
pt a afla convolutia si dupa normalizam

# 2.Robotzii
**parse_data.m**
Citim n si vectorii coloana x si y cu n + 1 elemente de abscise si ordonate
**spline_c2.m**
Calculam n si definim mat A cu 4 * n ecuatii si b vectorul de termeni liberi.
Folosim nr pt a contoriza liniile mat A. In primul todo punem 1 in matrice
pt coeficientii lui ai si completam b cu yi. In al doilea todo calculam 
diferenta xn+1 - xn cu completam in matrice coeficientii lui an-1 bn-1 dn-1.
In al treilea todo ne asiguram ca in nodurile din interior e continuu. Apoi faceam
asta pt derivata de ord 1 si de ord 2 si in final la ultimul todo punem conditia
de spline natural dupa aflam vectorul de coef
**P_spline.m**
Calculam n si parcurgem vectorul de x_interp. Gasim un interval xj xj + 1 in care sa
se incadreze si cautam punctul din vectorul de coef de unde incepe coef lui 
aj bj etc. Apoi calculam pasul scazand din x_interp curent x din int unde
x_interp apartine [x(int), x(int +1)]. Dupa folosind coef lui xj calculam
polinomul si salvam rezultatul in y_interp
**vandermonte.m**
Calculam n si definim mat A si o umplem cu coeficienti lui a0..an-1 pt fiecare
xi cu formula si apoi rezolvam sistemul liniar pt a afla coeficientii
**P_vandermonde.m**
Calculam n si apoi parcurgem vectorul x_interp. Apoi pt fiecare x calculez
polinomul cu vectorul de coef prin formula si apoi atribui valoarea in 
vectorul y_interp

#3. Recommendations
**read_mat.m**
Citim din fisierul csv cu fct csvread matricea
**preprocess.m**
Pt a calc matricea redusa parcurgem matricea pe randuri si numaram nr de reviews
de pe fiecare rand iar daca acesta este cel putin min_reviews putem adauga
randul i la matricea redusa. Tinem minte nr randului ei cu un contor row.
**cosine_similarity.m**
Inmultim vectorii coloana A si B si transpunem A pt potrivire si ii impartim la
normele lor inmultite
**recommendations.m**
Citim si procesam matricea dupa cu functia svds aflam mat V cu val proprii ale
themes. Apoi luam randul din mat V cu indexul liked_theme si il transpunem pt
a calcula dupa similaritatea si verificam similaritatea dintre randul cu indexul
liked_theme si celelalte randuri ale lui V. Luam si un vector de indici si ii sortam
simultam pt a avea indicele cu cea mai mare similaritate primul. Dupa aceea punem
in vectorul recoms indicii randurilor din V cu cea mai mare similaritate dar care
sunt diferiti de cel cu care le am comparat.
