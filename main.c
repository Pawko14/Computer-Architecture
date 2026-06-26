#include<stdio.h>

// KOLOS 2 ZADANIA

/*int* kopiaTablicy(int tab1[], unsigned int n);
char* komunikat(char* tekst);
int* szukaj_elem_min(int tab[], int n);
void szyfruj(char* tekst);
unsigned int kwadrat(unsigned int a);
unsigned  __int64 sort(unsigned  __int64* tab1, unsigned int n);
double plusJeden(double x);
unsigned int NWD(unsigned int x, unsigned int y);
float  miesz2float(int x);
float floatRazyFloat(float x, float y);
float razy32(float x);
void aktualna_godzina(char* godzina);
float obj_stozka_sc(float r, float R, float h);
void wyswietl64bity(long long);
double ciag(unsigned int *x);
float* XYZ2R(float* tablXYZ, int n);
float M2F(int p);
void CiagZnakow(char* ciagZ,int n);
short F2H(float a);
unsigned __int64 sortowanie1(unsigned __int64* tabl, unsigned int n);
unsigned int NWD1(unsigned int a, unsigned int b);
float obj_stozka_sc1(float r, float R, float h);
unsigned int zamien_na_binarny(wchar_t* znaki);
float szereg(unsigned int n);
float szeregx1(unsigned int n);
wchar_t* zamien_na_base12(unsigned int x);
void* rozklad(unsigned __int64* tabl, unsigned int n);
__int64 float2miesz(float* q);
int drukSzeroki(char tab1[] , int n);
int drukSzeroki1(char tab1[] , int n);
int drukSzeroki1ZMalloc(char tab1[] , int n);
short int wyswietl(char* napis);
float nowy_exp(float x);
int roznica(int* a, int** b);
unsigned int liczba_procesorow();
unsigned int liczba_procesorow1();

*/

// egzamin

int numerPartycjiAktywnej(void* MBR);

int main() {

	//Wywolania Kolos 2
	
	/*
	//kopiaTablicy
	int tab1[5] = { 1,2,3,4,5 };
	int* tab2 = kopiaTablicy(tab1, 5);

	for (int i = 0; i < 5; i++) {
		printf("%d , ", tab2[i]);
	}
	printf("\n");
	*/
	// komunikat
	char* tekst = "Zadanie 3 - komunikat";
	int x = 22;
	char* tekst1 = komunikat(tekst);
	for (int i = 0; i < x + 5; i++) {
		printf("%c", tekst1[i]);
	}
	/*
	//Element minimalny
	int pomiary[7] = { 3,2,5,7,6,1,5 }, * wsk;
	wsk = szukaj_elem_min(pomiary, 7);
	printf("\n Element minimalny = %d\n", *wsk);
	//szyfruj
	char Tekst[] = "To jest";
	szyfruj(Tekst);
	for (int i = 0; i < 7; i++) {
		printf("%c", Tekst[i]);
	}
	//kwadrat
	unsigned int a = 6;
	unsigned int odp = kwadrat(a);
	printf("\nodpowiedz : %u\n", odp);

	// sort
	unsigned __int64 tab[6] = { 5, 4, 7, 6, 8, 9 };
	unsigned __int64 najwieksza = sort(tab, 6);
	printf("Tablica po posortowaniu : ");
	for (int i = 0; i < 6; i++) {
		printf("%I64u ", tab[i]);
	}
	printf("\nNajwiekszy element : %I64u", najwieksza);

	// PLUS JEDEN NIE ZROBIONE BO CIEZKIE 
	double l1 = 2.0;
	double l2 = plusJeden(l1);
	printf("%f", l2);

	// NWD

	unsigned int a1 = 70, b = 28;
	unsigned int wynik = NWD(a1, b);
	printf("\n%u", wynik);

	// MIESZ32

	int MIESZ32 = 0x00000840;
	float ANS = miesz2float(MIESZ32);
	printf("\n%f", ANS);


	// floatRazyFloat
	float f1 = 2.5f, f2 = 3.25f;
	float fW = floatRazyFloat(f1, f2);
	printf("\nxd %f", fW);

	//razy32

	float fr1 = 3.0f;
	float frW = razy32(fr1);
	printf("\n%f", frW);

	// GetSystemTime@4

	char godzina[2];
	aktualna_godzina(godzina);
	printf("\n%c%c", godzina[0], godzina[1]);

	// Objetosc stozka scietego

	float wynikOSS = obj_stozka_sc(7, 3, 4.2f);
	printf("\n%f", wynikOSS);

	// wypisz 64 bity
//	long long ll = 0xfffffffffffffffe;
	//wyswietl64bity(ll);

	//ciag 
	unsigned int x21 = 3;
	double Sa = ciag(&x21);
	printf("\n%f", Sa);

	// CIEXYZ

	printf("\n");
	float CIE[] = { 1,2,3,4,5,6,7,8,9 };
	float* XYZ = XYZ2R(CIE, 3);
	for (int i = 0; i < 3; i++) {
		printf("%f ", XYZ[i]);
	}
	//Miesz32 to float
	float M2F1 = M2F(0x0348f32e);

	//Ciag znakow 
	char* qa = "Politechnika";

	CiagZnakow(qa, 12);

	float a31 = 3.0f;
	short s1 = F2H(a31);

	// SORTOWANIE 

	unsigned __int64 DF[] = { 3,2,5,8,1 };
	unsigned __int64 DF1 = sortowanie1(DF, 5);

	printf("\n");
	for (int i = 0; i < 5; i++) {
		printf("%llu ", DF[i]);
	}
	printf("\n%llu ", DF1);

	// 14.01.2014 

	// NWD1

	unsigned int jeden = 12, dwa = 18;
	unsigned int WWA = NWD1(jeden, dwa);
	printf("\n%u", WWA);


	// Objetosc stozka 
	float r2 = 2.0f, R2 = 3.0f, h2 = 3.0f;
	float WWB = obj_stozka_sc1(r2, R2, h2);
	printf("\n%f", WWB);

	// 18 02 2016 

	// zamien na binarny
	wchar_t znaki[] = { 0x0031,0x0034,0x218B,0x0000 };
	unsigned int Binarny = zamien_na_binarny(znaki);
	printf("\n Binarny: %u", Binarny);

	// szereg
	unsigned int qsw = 4;
	float szereg1 = szereg(qsw);
	printf("\n%f", szereg1);

	// Grupa B 

	// zamien_na_base12

	unsigned int ZNB12 = 203;
	wchar_t* WZNB = zamien_na_base12(ZNB12);

	// szereg bez rekurencji
	unsigned int q12 = 4;
	float szereg2 = szeregx1(q12);
	printf("\n%f", szereg2);

	unsigned __int64 tabela[] = { 33,15,63,64 };
	rozklad(tabela, 4);

	// 19.01.2017 grupa 2

	//drukSzeroki
	printf("\n");
	char dff[] = { 'A','k','o' };
	int xxx = drukSzeroki(dff, 3);
	//float2miesz
	float q23 = 0.375f;
	__int64 ssd = float2miesz(&q23);

	//19.01.2017 grupa 3

	char napis42[5] = { 'B','a','j','t',0};
	short int xd = wyswietl(&napis42);

	// robie to jeszcze raz zeby dobrze zrozumiec dzialanie stosu 

	printf("\n");
	int xx1 = drukSzeroki1(dff, 3);

	printf("\n");
	int xx2 = drukSzeroki1ZMalloc(dff, 3);

	float lk = 3;
	float nowyE = nowy_exp(lk);
	printf("\n %f", nowyE);

	int dds = 5;
	int dds1 = 2;
	int* wsk1 = &dds1;
	printf("\n%d", roznica(&dds, &wsk1));

	printf("\n%u", liczba_procesorow());
	printf("\n%u", liczba_procesorow1());

	*/

	//WYWOLANIA EGZAMIN

	// Numer Partycji aktywnej
	
	// Nie wiem jak to wywolac XDDDD, trzeba miec jakies MBR z dysku wiec nie mam pojecia


	return 0;
}