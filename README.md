# PG2D_lato_2025_stacjonarne_Midnight_Pixels

<img width="720" height="341" alt="image" src="https://github.com/user-attachments/assets/cde44a1e-4776-4b01-b9aa-254a1ffebb98" />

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

## **Jakub Wiślicki**
Role:
1) Opracowanie ścieżki dźwiękowej
2) Utrzymanie spójności koncepcji
## Wykonane prace:
Opracowanie ścieżki dźwiękowej
### 1) Kompozycja, poprawa oraz mastering 4 utworów wraz z wersjami zapętlanymi w nieskończoność:
[Main Menu](https://soundcloud.com/jakub-wi-licki/spell-forager-ost-main-menu) – utwór stworzony z myślą o menu głównym, lekki, nacechowany emocjami <br>
[An Ambush](https://soundcloud.com/jakub-wi-licki/spell-forager-ost-an-ambush) – muzyka do walki, energiczna, motywująca do działania <br>
[Night Veil](https://soundcloud.com/jakub-wi-licki/spell-forager-ost-night-veil) – pierwotnie utwór do eksploracji w nocy, ostatecznie alternatywny utwór do spokojniejszej walki <br>
[The Path](https://soundcloud.com/jakub-wi-licki/spell_forager_ost_the_path) – remix Night Veil, spokojniejsza wersja piosenki, stworzona pod eksplorację nocną <br>
### 2) Efekty dźwiękowe
Do gry potrzebna była lista dźwięków, które zwiększą immersyjność rozgrywki, lista powstała we współpracy z całym zespołem, część składa się z dźwięków nagranych własnoręcznie, resztę stanowią zmodyfikowane dźwięki z serwisu pixabay.com.
#### 2.1) Lista dźwięków
acid - https://pixabay.com/sound-effects/acid-spell-cast-squish-ball-impact-01-286782/ <br>
acid_rain - https://pixabay.com/sound-effects/steam-sfx-26907/ <br>
bleed - https://pixabay.com/sound-effects/water-splash-46402/ <br>
book_close - własny <br>
book_open - własny <br>
book_page_flip - własny <br>Opponent
bookmark - własny <br>
boulder_fall - https://pixabay.com/sound-effects/falling-pebbles-rocks-and-boulders-168593/ <br>
burn - https://pixabay.com/sound-effects/lighter-click-fire-woosh-326482/ <br>
card_destruction00X - własny <br>
change_battle_space - własny <br>
chest_close - własny <br>
chest_open - własny <br>
damage_taken00X - https://pixabay.com/sound-effects/suffering-damage-284365/ <br>
dull_blow - własny <br>
earth_pillar_from_ground -  https://pixabay.com/sound-effects/falling-pebbles-rocks-and-boulders-168593/ <br>
end_turn - własny <br>
enemy_detection - własny <br>
enemy_dying - https://pixabay.com/sound-effects/super-deep-growl-86749/ <br>
growl - własny <br>
object_destruction - https://pixabay.com/sound-effects/falling-pebbles-rocks-and-boulders-168593/ <br>
object_interaction - własny <br>
roar - własny <br>
room_enter - własny <br>
slash - https://pixabay.com/sound-effects/slash-21834 <br>
smite - https://pixabay.com/sound-effects/lightening-bang-impact-40580 <br>
split - własny <br>
step_dirt00X - https://pixabay.com/sound-effects/walk-on-dirt-1-291981 <br>
step_grass00X -  https://pixabay.com/sound-effects/walk-on-grass-1-291984 <br>
step_sand00X - https://pixabay.com/sound-effects/sand-step-95801 <br>
step_stone00X - https://pixabay.com/sound-effects/foot-steps-sfx-182674 <br>
step_wood00X - https://pixabay.com/sound-effects/walking-on-a-wooden-floor-72829 <br>
stun - https://pixabay.com/sound-effects/bell-309549 <br>
### 3) Utrzymanie spójności koncepcji
Podczas tworzenia projektu ważnym było utrzymanie spójniej koncepcji, zarówno w kwestii gameplay'u jak i audiowizualnej, dlatego nadzorowałem utrzymanie oryginalnego zamysłu, a w razie istotnych zmian naciskałem, o grupowe podejmowanie decyzji.
### 4) Stworzenie poniższego shadera
Własny Shader:

Shader służy do wizualizacji "śmierci" entity podczas walki.
---

## **Jakub Jaworski**
## Role:
1) Game Developer/Programmer
2) Level Designer

## Wykonane prace:
### 0) Udział w opracowaniu koncepcji

### 1) Projektowanie 'combat system, file system'

#### 2.1 Projektowanie Mapy
- Opracowanie układu mapy, rozmieszczenia obiektów, interakcji

#### 2.2 Projektowanie Kart
- Opracowanie systemu zarządzania kartami

#### 2.3 Projektowanie Walki
- Opracowanie przebiegu walki

#### 2.4 Projektowanie UI
- Opracowanie układu interfejsu, interakcji

### 2) Implementacja 'combat system'

#### 2.1 Implementacja Mapy
- Utworzenie układu mapy, rozmieszczenia obiektów, interakcji

#### 2.2 Implementacja Entity
- Utworzenie systemu zarządzania obiektami [player, feature, opponent]

#### 2.3 Implementacja Kart
- Utworzenie systemu zarządzania kartami

#### 2.4 Implementacja Walki
- Utworzenie przebiegu walki

### 3) Implementacja 'main menu'

#### 3.1 Implementacja Menu
- Utworzenie układu, rozmieszczenia obiektów, interakcji

#### 3.2 Implementacja Controls
- Utworzenie układu, rozmieszczenia obiektów, interakcji

#### 3.3 Implementacja Introduction
- Utworzenie układu, rozmieszczenia obiektów, interakcji

<details>
<summary>combat_loop</summary>
<img width="423" height="685" alt="image" src="https://github.com/user-attachments/assets/fcba03e9-1a50-420c-a3f5-b5c3257e51e0" />
</details>

#### 2.5 Implementacja UI
- Utworzenie interfejsu

<details>
<summary>top_bar_ui</summary>
<img width="970" height="540" alt="image" src="https://github.com/user-attachments/assets/18fe040d-b663-4d28-9188-b45334c84e67" />
</details>

<details>
<summary>bottom_bar_ui</summary>
<img width="970" height="540" alt="image" src="https://github.com/user-attachments/assets/661405eb-a258-4adb-8a11-2dc5c79e616e" />
</details>

#### 2.6 Efekty Audio
- Integracja audio [tasowanie, dobieranie, tło muzyczne]

#### 2.7 Połączenie
- Integracja 'combat system' z innymi elementami projektu ['night system']

### 3) Stworzenie grafiki 'card'

<details>
<summary>cost_frame</summary>
    <img width="22" height="21" alt="cost_frame" src="https://github.com/user-attachments/assets/9ef13721-1937-4f8c-9438-5aae0f1e2678" />
</details>

<details>
<summary>base_frame</summary>
    <img width="62" height="94" alt="base_frame" src="https://github.com/user-attachments/assets/7123407a-d7bf-4c3b-9219-822567c4641b" />
</details>

<details>
<summary>full card</summary>
    <img width="62" height="96" alt="image" src="https://github.com/user-attachments/assets/5312b8b7-c603-4aeb-ab0c-60d4bd401a3f" />
</details>

### 4) Uporzątkowanie 'night system, combat system, file system'

### 5) Stworzenie shadera

<details>
<summary>animation</summary>
    ![animation](https://github.com/user-attachments/assets/2b2d6472-bb05-4140-b117-3f166b01782e)
</details>

<details>
<summary>code</summary>

```glsl
shader_type canvas_item;

uniform float progress = -1.0;
uniform float noiseForce = 0.2;
uniform sampler2D noiseTexture;
uniform float borderWidth = 0.06;
uniform float direction = 180.0;
uniform float time = 0.0;

vec3 fire_gradient(float t) {
    return mix(vec3(1.0, 0.5, 0.0), vec3(1.0, 0.0, 0.0), clamp(t, 0.0, 1.0));
}

vec2 degreesToPerpendicular() {
    return vec2(cos(radians(direction)), -sin(radians(direction)));
}

void fragment() {
    vec2 normUV = UV * 2.0 - 1.0;

	float wrappedTime = mod(time, 20.0);

    float n1 = texture(noiseTexture, UV * 0.4 + vec2(wrappedTime * 0.05)).r;
    float n2 = texture(noiseTexture, UV * 1.2 + vec2(0.0, wrappedTime * 0.03)).g;
    float noise_val = (n1 + n2 * 0.5) * noiseForce;

    float burnLine = dot(normUV, degreesToPerpendicular()) + normUV.y * 0.1 + noise_val;

    float edge_t = smoothstep(progress, progress + borderWidth, burnLine);

    vec3 color_out;
    float alpha_out;

    if (burnLine < progress) {
        color_out = vec3(0.0);
        alpha_out = 0.0;
    } else if (burnLine < progress + borderWidth) {
        vec3 fireColor = fire_gradient(1.0 - edge_t);
        color_out = mix(COLOR.rgb, fireColor, 1.0 - 0.4 * edge_t);
        alpha_out = mix(COLOR.a, 0.0, 1.0 - edge_t);
    } else {
        color_out = COLOR.rgb;
        alpha_out = COLOR.a;
    }

    COLOR.rgb = color_out;
    COLOR.a = alpha_out;
}
```
</details>

## **Sara Tkaczyk**
## Role:
1) Grafik
2) Utrzymanie wspólnej koncepcji

## Wykonane prace

### 0) Udział w tworzeniu koncepcji gry.

### 1) Projektowanie graficzne i oprawa wizualna:
#### Zaprojektowanie koncepcji wizualnej gry, w tym ogólna estetyka, styl i klimat.
#### Znajdowanie oraz selekcja materiałów graficznych potrzebnych do gry.
#### Tworzenie i dobór odpowiednich czcionek zgodnych z klimatem gry.
#### Bieżąca edycja, dostosowywanie i opisywanie grafik na potrzeby projektu.
#### Dostosowanie ikony gracza (UI i noc)
#### Zaplanowanie rozkładu ekranów:
#### - Menu głównego
#### - menu kończącego grę (win i lose),
#### - ekranu sterowania,
#### - książki,
#### - Interfejs HUD, w tym przyciski i panele
#### - Nocy i walki

### 2) Stworzone autorskie grafiki:
#### Tła:
- Grafika tła nocnego
- Grafika korytarza
- Grafika wnętrza wagonu
#### Menu:
- Grafika do menu głównego
- Logo gry
#### UI i HUD:
- Animowany pasek craftingu
- Przyciski
- Holdery (ramki, kontenery)
#### Walka:
- Kratki do systemu walki: Kratka podstawowa, Indykator ruchu, Indykator zderzenia, Kratka zaznaczenia, Kratka ataku
#### Ikony efektów statusowych:
- Bleed,
- Burn,
- Poison,
- Stun
#### Książka:
- Ikony do interfejsu książki
- Dostosowywanie książki 
#### Crafting składniki:
- Cornucopia
- Death’s Breath
- Endless Flame
- Essence of Death
- Essence of Life
- Golden Ember
- Golden Ingredients
- Golden Scales
- Ice Shell
- Void Essence
#### Grafiki do ekranu sterowania (przyciski i myszka)
#### Karty: Znalezienie odpowiadających ramek i ich dostosowanie do koncepcji

### 3) Zaprogramowane animacje:
#### Animacja flinch przy otrzymaniu obrażeń (reakcja postaci na cios)
### 4) Zaplanowanie zarysu fabuły. Napisanie wstępu fabularnego i zakończenia gry.

### 5) Shader:
#### Shader do efektów statusowych w walce — wizualne przedstawienie nałożonych efektów na przeciwnika lub gracza (Bleed, Burn, Poison, Stun)

<details>
<summary>code</summary>

```glsl

shader_type canvas_item;

uniform vec4 base_color : source_color = vec4(1.0, 0.0, 0.0, 0.5);
uniform vec4 stripe_color : source_color = vec4(1.0, 1.0, 1.0, 0.5);
uniform float effect_strength : hint_range(0.0, 1.0) = 0.0;
uniform float time : hint_range(0.0, 5.0) = 0.0;

uniform float stripe_frequency : hint_range(1.0, 100.0) = 50.0;
uniform float stripe_speed : hint_range(0.0, 10.0) = 5.0;
uniform float stripe_sharpness : hint_range(0.0, 20.0) = 8.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    float pulse = sin(time * 3.14159) * 0.5 + 0.5;

    float diagonal_uv = UV.x + UV.y;
    float wave = sin(diagonal_uv * stripe_frequency - time * stripe_speed);
    float stripe = smoothstep(0.5 - 0.5 / stripe_sharpness, 0.5 + 0.5 / stripe_sharpness, (wave + 1.0) * 0.5);

    vec4 base_overlay   = base_color * pulse * effect_strength * 1.2;
    vec4 stripe_overlay = stripe_color * stripe * pulse * effect_strength * 0.3;
    vec4 final_overlay  = base_overlay + stripe_overlay;

    final_overlay.a *= tex_color.a;
    COLOR = mix(tex_color, final_overlay, final_overlay.a);
}

```
</details>


## Wykorzystane assety:

- [Tileset Topdown Demo – narehop](https://narehop.itch.io/tileset-topdown-demo)
(Use the assets in commercial and non-commercial video games and personal projects and related promotional materials. Edit the assets as much as you like for use in projects. Publish work using these assets on websites relating to art, games, and similar)
- [16x16 Puny World – merchant-shade](https://merchant-shade.itch.io/16x16-puny-world)
(LICENSE (CC0))
- [Hana Caraka: Farming & Foraging – otterisk](https://otterisk.itch.io/hana-caraka-farming-foraging)
(Let me know if you're using this asset for your project (I'll share it on my Itch page) Use these assets in any commercial or non-commercial project. Modify the assets as much as you like.Credit is not necessary, but greatly appreciated)
- [Hana Caraka: Topdown Tileset – otterisk](https://otterisk.itch.io/hana-caraka-topdown-tileset)
(Let me know if you're using this asset for your project (I'll share it on my Itch page) Use these assets in any commercial or non-commercial project. Modify the assets as much as you like.Credit is not necessary, but greatly appreciated)
- [Hana Caraka: Livestock & Fish – otterisk](https://otterisk.itch.io/hana-caraka-livestock-fish)
(Let me know if you're using this asset for your project (I'll share it on my Itch page) Use these assets in any commercial or non-commercial project. Modify the assets as much as you like.Credit is not necessary, but greatly appreciated)
- [Pixel Art Top Down Basic – cainos](https://cainos.itch.io/pixel-art-top-down-basic)
(LICENCE
This asset pack can be used in both free and commercial projects. 
You can modify it to suit your own needs. 
Credit is not needed but appreciated.  
You may not redistribute it or resell it.)
- https://liberatedpixelcup.github.io/Universal-LPC-Spritesheet-Character-Generator/#?body=Body_color_light&head=Human_male_light&sex=female
(body/bodies/female/light.png
	- Note: see details at https://opengameart.org/content/lpc-character-bases
	- Licenses:
		- OGA-BY 3.0
		- CC-BY-SA 3.0
		- GPL 3.0
	- Authors:
		- Benjamin K. Smith (BenCreating)
		- bluecarrot16
		- TheraHedwig
		- Evert
		- MuffinElZangano
		- Durrani
		- Pierre Vigier (pvigier)
		- ElizaWy
		- Matthew Krohn (makrohn)
		- Johannes Sjölund (wulax)
		- Stephen Challener (Redshrike)
	- Links:
		-https://opengameart.org/content/liberated-pixel-cup-lpc-base-assets-sprites-map-tiles)
- https://humblepixel.itch.io/super-asset-bundle-2-adventure-time
(License
: CAN BE USED :
You can only use these assets in commercial & non-commercial projects.
You can modify these assets.
: CAN NOT BE USED :
You can not redistribute or resale, even if modified.
Credits are needed but not Required.)
- https://batareya.itch.io/pixel-art-ccg-like-frames
(License:
    This asset pack can be used in free and commercial projects.
    You can modify it to suit your own needs.
    Credit is not necessary, but appreciated.
    You may not redistribute it or resell it.)

- https://clockworkraven.itch.io/raven-fantasy-icons
(Licence: https://drive.google.com/drive/folders/121s8vaEk2h2Y-3cHDlfkKcwojsySYh3q)
- https://clockworkraven.itch.io/rpg-icon-pack-400-skills-and-spells-clockwork-raven-studios
(Licence: https://drive.google.com/drive/folders/121s8vaEk2h2Y-3cHDlfkKcwojsySYh3q)

### Czcionki:
-	https://unfilledflag.itch.io/nicer-nightie
(free for free projects)
-	https://datagoblin.itch.io/monogram
(CC0)
-	https://valiegraphie.itch.io/darinia-medieval-pixel-font
(The Darinia font is licensed for personal and commercial use. 
You can use, study and modify the font for commercial or non-commercial works of yours. You can not distribute or sell this font without any substantial modifications.
Crediting is appreciated but not required.)


## Badges

[![GPLv3 License](https://img.shields.io/badge/License-GPL%20v3-yellow.svg)](https://opensource.org/licenses/)

## Daniel Szymczak  
## Role:  
1) Game Designer  
2) Grafik  

## Wykonane prace:  

### 1) Game Design  
- Opracowanie dokumentów projektowych i elementów koncepcji gry  
- Stworzenie koncepcji **systemu walki**  
- Stworzenie koncepcji **systemu craftingu i surowców**  
- Opracowanie koncepcji **muzycznej**  

### 2) Grafika  
- Wykonanie **renderów 3D** konwertowanych następnie do animacji 2D:  
  - Postać bohaterki – animacje używane w walce oraz w trybie nocy  
  - Potwór slime – wraz z animacjami w walce  
  - Potwór ghoul – wraz z animacjami w walce  
- Stworzenie renderów obiektów używanych w walce i w trybie nocy:  
  - **Głaz**  
  - **Pień**  
  - **Skrzynia** wraz z animacją otwierania  

### 4) Shader:
#### Shader graficzny używany podczas przejścia do sceny walki — efekt dynamicznego rozmycia postaci w momencie napotkania przeciwnika

<details>
<summary>code</summary>

```glsl

shader_type canvas_item;

uniform bool shaking       = true;
uniform float amplitude    = 1.0;
uniform float noise_scale  = 20.0;
uniform float noise_speed  = 20.0;

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1,311.7))) * 43758.5453123);
}

float noise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);
  float a = hash(i + vec2(0.0,0.0));
  float b = hash(i + vec2(1.0,0.0));
  float c = hash(i + vec2(0.0,1.0));
  float d = hash(i + vec2(1.0,1.0));
  vec2 u = f*f*(3.0-2.0*f);
  return mix(a, b, u.x) +
  (c - a) * u.y * (1.0 - u.x) +
  (d - b) * u.x * u.y;
}

void fragment() {
  if (shaking) {
    vec2 uv = UV;
    vec4 orig = texture(TEXTURE, uv);
    if (orig.a <= 0.0) {
      discard;
    }

    float nx = noise(uv * noise_scale + vec2(TIME * noise_speed, 0.0));
    float ny = noise(uv * noise_scale + vec2(0.0, TIME * noise_speed));
    vec2 rand_dir = normalize(vec2(nx * 2.0 - 1.0, ny * 2.0 - 1.0));

    float n = noise(uv * noise_scale + vec2(TIME * noise_speed));
    float off = (n * 2.0 - 1.0) * amplitude;

    vec2 uv2 = uv + rand_dir * off * TEXTURE_PIXEL_SIZE;
    COLOR = texture(TEXTURE, uv2);
  }
}

```

</details>

## Marek Koprek
## Role:  
1) Game Developer / Programmer  
2) Level Designer

## Wykonane prace:  

### 1. Implementacja **sceny pokoju**  
### 2. Implementacja **sceny korytarza**  
### 3. Generowanie mapy z **pokojami i korytarzami** w scenie nocy  
### 4. Stworzenie **UI sceny nocy**  
### 5. Implementacja **menu**:  
   - **Bestiariusz**  
   - **Ekwipunek z przedmiotami**  
   - **Ekwipunek kart**  
### 6. System **ekwipunku**  
### 7. System **craftingu kart** 

### 8. Shader:
#### Shader graficzny nakładany na skrzynie do momentu jej otworzenia — efekt błysku przechodzącego po obiekcie

<details>
<summary>code</summary>

```glsl

shader_type canvas_item;

uniform sampler2D vertical_gradient;
uniform sampler2D color_gradient;
uniform float size_effect: hint_range(-5.0, 5.0, 0.05) = 0.1;
uniform float speed = 0.8;
uniform float highlight_strength: hint_range(-4.0, 4.0, 0.05) = 0.5;
uniform bool color_mode_toggle = false;
uniform bool is_horizontal = false;
uniform float pause_duration = 0.5;

void fragment() {
	vec4 old_color = COLOR;
	float time = TIME * abs(speed);
	float effect_cycle_duration = 1.0 + pause_duration;
	float mod_time = mod(time, effect_cycle_duration);
	float progress = mod_time / (1.0);
	if (mod_time > 1.0) {
		progress = 1.0;
	}
	if (speed < 0.0) {
		progress = 1.0 - progress;
	}
	float current_time = mix(0.0 - size_effect, 1.0 + size_effect, progress);
	float effect_lower_bound = current_time - size_effect;
	float effect_upper_bound = current_time + size_effect;
	float position_value = (is_horizontal) ? UV.x : UV.y;
	float effect_distance = smoothstep(effect_lower_bound, current_time, position_value) - smoothstep(current_time, effect_upper_bound, position_value);
	float inner_effect_position = smoothstep(effect_lower_bound, effect_upper_bound, position_value);
	vec2 color_position = (color_mode_toggle) ? vec2(UV.x, inner_effect_position) : vec2(progress);
	vec4 new_color = vec4(texture(color_gradient, color_position));
	new_color = mix(old_color, new_color, vec4(texture(vertical_gradient, vec2(progress))));
	COLOR.rgb = mix(old_color.rgb, new_color.rgb, vec3(effect_distance * highlight_strength));
}

```

</details>
