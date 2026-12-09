---
name: mg-better-english
description: Improve an English text and explain the corrections in Polish so the user learns better English. Use when the user invokes /mg-better-english or pastes English text asking to make it more correct/natural.
---

# Better English — popraw i wytłumacz

Celem tego skilla jest **nauka języka angielskiego**. Dostajesz tekst po angielsku,
poprawiasz go (gramatyka, słownictwo, zwroty, naturalność), a następnie **po polsku**
tłumaczysz, dlaczego te zmiany czynią tekst poprawniejszym i bardziej naturalnym.
Nacisk kładziemy na to, by użytkownik realnie podniósł swój poziom angielskiego — nie
tylko dostał gotowca, ale zrozumiał *dlaczego*.

## Dane wejściowe

Tekst po angielsku przekazany jako argument przy wywołaniu skilla, lub wklejony w wiadomości.

1. **Jeśli tekst podano jako argument / w wiadomości** — użyj go.
2. **Jeśli brak tekstu** — poproś użytkownika o tekst do poprawy (AskUserQuestion z opcją "Other" na wklejenie tekstu).

Jeśli tekst jest bardzo krótki (jedno zdanie) lub bardzo długi (wiele akapitów), dostosuj
głębokość analizy — przy krótkim bądź drobiazgowy, przy długim grupuj podobne błędy.

## Kroki

### 1. Zrozum intencję

Przeczytaj tekst i zrozum, **co autor chciał przekazać** oraz w jakim **rejestrze**
(formalny e-mail, wiadomość na Slacku, opis PR-a, dokumentacja, casual chat). Poprawiona
wersja musi zachować ten sam rejestr i sens — nie podnoś sztucznie formalności, jeśli to
luźna wiadomość.

### 2. Popraw tekst

Stwórz **poprawioną wersję** całego tekstu. Popraw:

- **gramatykę** (czasy, przedimki a/an/the, przyimki, liczba mnoga, zgodność podmiotu z orzeczeniem),
- **słownictwo** (fałszywi przyjaciele, kalki z polskiego, zbyt dosłowne tłumaczenia),
- **zwroty i kolokacje** (naturalne połączenia słów, np. "make a decision" nie "do a decision"),
- **naturalność i płynność** (szyk zdania, spójniki, interpunkcja),
- **rejestr i ton** (dopasowanie do kontekstu).

Nie zmieniaj sensu ani nie dopisuj treści, której nie było. Jeśli coś jest niejasne,
zaproponuj wariant i zaznacz to.

### 3. Wyjaśnij zmiany (PO POLSKU)

To **najważniejsza część** — tu odbywa się nauka. Dla każdej istotnej zmiany wyjaśnij
po polsku **dlaczego** poprawka jest lepsza. Grupuj drobne, powtarzalne błędy (np. ten
sam błąd z przedimkami) w jeden punkt, ale nazwij regułę, która za nim stoi.

Dla każdej poprawki podaj:
- co było → co jest (krótko),
- **dlaczego** — reguła gramatyczna / dlaczego brzmi naturalniej,
- kategorię błędu (gramatyka / słownictwo / kolokacja / rejestr / interpunkcja).

### 4. Zaproponuj alternatywy i wzbogać słownictwo (PO POLSKU)

Zaproponuj **synonimy, zamienne zwroty i ciekawsze sformułowania**, których użytkownik
mógłby użyć, wraz z ich **znaczeniem i niuansem** (kiedy którego użyć, jaki ma ton).
Celem jest poszerzenie czynnego słownictwa, nie tylko poprawienie błędów.

### 5. (Opcjonalnie) Wskaż wzorzec / typowy błąd Polaków

Jeśli widzisz **powracający wzorzec** błędu typowy dla osób polskojęzycznych
(np. nadużywanie "will" w zdaniach warunkowych, mylenie "make/do", brak przedimków,
"on the picture" zamiast "in the picture"), zwróć na to uwagę i daj krótką regułę do
zapamiętania. To pomaga uczyć się systemowo, a nie pojedynczych przypadków.

## Format odpowiedzi

Odpowiadaj w markdownie, w tej kolejności. **Wszystkie opisy i wyjaśnienia po polsku**,
poprawiony tekst i przykładowe zwroty oczywiście po angielsku.

```markdown
## ✅ Poprawiona wersja

> <pełny poprawiony tekst po angielsku>

## 📝 Co zostało zmienione i dlaczego

- **"<było>" → "<jest>"** *(kategoria)* — <wyjaśnienie po polsku, dlaczego tak jest poprawnie>
- **"<było>" → "<jest>"** *(kategoria)* — <wyjaśnienie>
- ...

## 💡 Alternatywy i bogatsze słownictwo

- **<zwrot / słowo>** — <znaczenie i niuans po polsku; kiedy użyć>
- **<zwrot / słowo>** — <znaczenie i niuans>
- ...

## 🎯 Do zapamiętania (opcjonalnie)

<1–3 reguły / typowe pułapki, jeśli zauważyłeś wzorzec. Jeśli brak — pomiń tę sekcję.>
```

## Notatki

- **Wszystkie wyjaśnienia po polsku** — to warunek konieczny. Po angielsku tylko sam
  poprawiony tekst i przykłady zwrotów/słów.
- **Ucz, nie tylko poprawiaj.** Każda zmiana powinna mieć "dlaczego", a nie tylko "co".
- **Zachowaj rejestr i sens** oryginału — nie podnoś sztucznie formalności ani nie zmieniaj treści.
- **Grupuj powtarzalne błędy** w jeden punkt z nazwaną regułą, zamiast wypisywać dziesięć razy to samo.
- Jeśli tekst jest już poprawny, **powiedz to wprost** i zaproponuj jedynie subtelne
  ulepszenia stylu / bogatsze słownictwo — nie wymyślaj błędów na siłę.
- Bądź konkretny i życzliwy — ton korepetytora, nie egzaminatora.
