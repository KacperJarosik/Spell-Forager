# PG2D_lato_2025_stacjonarne_Midnight_Pixels
## **Kacper Jarosik**
Role:
1) Game Developer/Programmer
2) Level Designer
## Wykonane prace:
Cała główna mapa - poza stworzeniem ścieżek dźwiękowych
### 1) Stworzenie głównej mapy 256 x 506 tile
Mapa posiada ścieżki, zbiorniki wodne (morze, jeziora, rzeki, wodospady), klify, kamienne płyty, oraz losowo generowane ułożenie trawy. Mapa zawiera też różne dekoracje, z którymi można wejść w kolizję: drzewa, krzaki, płoty, dzbany gliniane, animowane ognisko, mosty, kamienie. Dodatkowo wszystkie zbiornki wodne posiadają animację. Wszystkie tile mają ustawione kolizje, ysort, oraz custom data layers: drewno, kamień, ziemia, piasek, trawa, woda
### 2) Ujednolicenie assetów
W grze użyte zostały assety w 4 zupełnie różnych stylach i zostały ręcznie ujednolicone z wykorzystaniem assprite, by posiadały podobną "kreskę" i paletę barw
### 3) Własne assety:
- wóz
- animacja posągów
- 3 rodzaje brzóz
- 3 rodzaje drzew z szyszkami
- 2 rodzaje muszli
- dodatkowe rodzaje trway i kamieni
- przedmioty do zbierania: 2 rodzaje szyszek, 2 rodzaje muszli, sniezka, patyk, 4 rodzaje lisci, 3 rodzaje jagód
- postać w widoku mapy głównej wraz z 6 animacjami po 6 klatek
### 4) Stworzenie scen wraz ze skryptami
#### 4.1 MainMap
Łączy wszystkie sceny: muzykę w tle (intro + loop), tilemapę, obiekty do zbierania, interaktywne obiekty oraz gracza
#### 4.2 Collectable Objects
Umożliwiają pozyskanie jakiegoś przedmiotu przy interakcji gracza pod warunkiem, że przedmiot jest dostępny np. jagody wyrosły na krzaku. Mają ustawioną kolizję zgraczem, animacje stanow, obszar interakcji, ysort i zaprogramowaną zmianę stanów wzrostu. Wykorzystują shader z obramowaniem. obiekty posiadają 2 rózne dźwięki interakcji w zależności o obiektu o zmiennym pitchu.
- glony 3 rodzaje
- warzywa: burak, pietruszka, marchewka, ziemniaki, sałata, cebula
- 2 rodzaje muszli
- 4 rodzaje krzaków
- 4 rodzaje drzew
#### 4.2 Items / drops
Wyświetlają animację wypadnięcia i dodają się do ekwikunku
- glony
- butelka
- puszka
- but
- 4 rodzaje ryb
- warzywa: burak, pietruszka, marchewka, ziemniaki, sałata, cebula
- 2 rodzaje muszli
- 4 rodzaje liści
- 3 rodzaje jagód
- patyk
- śnieżka
- 2 rodzaje szyszek
#### 4.3 cart
Przekierowuje do ekranu menu craftingu. Ma ustawioną kolizję zgraczem, grafike, obszar interakcji, ysort. Wykorzystuje shader z obramowaniem.
#### 4.4 music
Odtwarza w pętli muzykę dla głównej mapy
#### 4.5 portal
Posiada 3 obszary aktywacji animacji i przekierowuje do ekranu walki. Ma ustawiony obszar interakcji, ysort. Wykorzystuje shader z obramowaniem.
#### 4.6 statues big / medium / small
Posiada 3 obszary aktywacji animacji i przekierowuje do ekranu walki. Ma ustawioną kolizję i ysort. 
#### 4.7 player
Umożliwia poruszanie się gracza wraz z kamerą i interakcję z obiektami. Potrafi chodzić w 8 kierunkach. Ma animacje przód, tył, bok zarówno dla stania w miejscu jak i chodzenia. W raz z chodzeniem zmienia się dźwięk kroków i efekt cząsteczek w zależności od powierzchni na jakiej się znajduje. Posiada kolizję oraz ysort. Dźwięki kroków są losowane z różnych kanałów o róznym pitchu.
#### 4.8 splash_effect
Cząsteczki imitujące kurz podczas chodzenia
#### 4.8 dust_effects
Cząsteczki imitujące pluskanie podczas chodzenia
### 5) Rozmieszczenie obiektów na mapie
### 6) Stworzenie własnych zdarzeń w Input map
WASD + E robi to samo co strzałki + SPACE. Posiadają wspólne zdarzenia: interaction, go_up, go_down, go_left, go_right
### 7) Stworzenie poniższego shadera
Własny Shader:

Shader służy do tworzenia białego obramowania obiektów, z którymi można wejść w interakcję. Dodatkowo ignoruje pixele częściowo przezroczyuste dzięki czemu cień obiektów jest pomijany przy obramowaniu.
<details>
<summary>Shader Code</summary>

```glsl
shader_type canvas_item;

uniform vec4 outline_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_thickness = 1.0;

void fragment() {
    vec2 size = vec2(textureSize(TEXTURE, 0));
    vec2 pixel = vec2(1.0) / size;

    float alpha = texture(TEXTURE, UV).a;

    if (alpha < 1.0) {
        bool found = false;
        for (int x = -1; x <= 1; x++) {
            for (int y = -1; y <= 1; y++) {
                vec2 offset = vec2(float(x), float(y)) * pixel * outline_thickness;
                float neighbor_alpha = texture(TEXTURE, UV + offset).a;
                if (neighbor_alpha == 1.0) {
                    found = true;
                    break;
                }
            }
            if (found) break;
        }

        if (found) {
            COLOR = outline_color;
        } else {
            COLOR = texture(TEXTURE, UV);
        }
    } else {
        COLOR = texture(TEXTURE, UV);
    }
}
```
</details>

## Wykorzystane assety:

- [Tileset Topdown Demo – narehop](https://narehop.itch.io/tileset-topdown-demo)
- [16x16 Puny World – merchant-shade](https://merchant-shade.itch.io/16x16-puny-world)
- [Hana Caraka: Farming & Foraging – otterisk](https://otterisk.itch.io/hana-caraka-farming-foraging)
- [Hana Caraka: Topdown Tileset – otterisk](https://otterisk.itch.io/hana-caraka-topdown-tileset)
- [Hana Caraka: Livestock & Fish – otterisk](https://otterisk.itch.io/hana-caraka-livestock-fish)
- [Pixel Art Top Down Basic – cainos](https://cainos.itch.io/pixel-art-top-down-basic)

---

## Badges

[![GPLv3 License](https://img.shields.io/badge/License-GPL%20v3-yellow.svg)](https://opensource.org/licenses/)
