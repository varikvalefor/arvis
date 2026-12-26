\documentclass{article}

\usepackage{ar}
\usepackage[bw]{agda}
\usepackage{ifsym}
\usepackage{xcolor}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{parskip}
\usepackage{mathabx}
\usepackage{unicode-math}
\usepackage{newunicodechar}

\newunicodechar{λ}{\ensuremath{\mathnormal\lambda}}
\newunicodechar{∃}{\ensuremath{\mathnormal\exists}}
\newunicodechar{∄}{\ensuremath{\mathnormal\nexists}}
\newunicodechar{∷}{\ensuremath{\mathnormal\Colon}}
\newunicodechar{∨}{\ensuremath{\mathnormal\vee}}
\newunicodechar{∈}{\ensuremath{\mathnormal\in}}
\newunicodechar{∉}{\ensuremath{\mathnormal\notin}}
\newunicodechar{∋}{\ensuremath{\mathnormal\ni}}
\newunicodechar{≡}{\ensuremath{\mathnormal\equiv}}
\newunicodechar{≢}{\ensuremath{\mathnormal\nequiv}}
\newunicodechar{≈}{\ensuremath{\mathnormal\approx}}
\newunicodechar{≟}{\ensuremath{\stackrel{?}{=}}}
\newunicodechar{⟨}{\ensuremath{\mathnormal\langle}}
\newunicodechar{⟩}{\ensuremath{\mathnormal\rangle}}
\newunicodechar{∎}{\ensuremath{\mathnormal\blacksquare}}
\newunicodechar{∶}{\ensuremath{\mathnormal\colon\!\!}}
\newunicodechar{⊹}{\ensuremath{\mathnormal\dag}}
\newunicodechar{▹}{\ensuremath{\mathnormal\triangleright}}
\newunicodechar{𝕗}{\ensuremath{\mathnormal{\mathbb{f}}}}
\newunicodechar{ℙ}{\ensuremath{\mathnormal{\mathbb{P}}}}
\newunicodechar{𝔽}{\ensuremath{\mathnormal{\mathbb{F}}}}
\newunicodechar{𝕊}{\ensuremath{\mathnormal{\mathbb{S}}}}
\newunicodechar{𝕃}{\ensuremath{\mathnormal{\mathbb{L}}}}
\newunicodechar{𝕄}{\ensuremath{\mathnormal{\mathbb{M}}}}
\newunicodechar{ℕ}{\ensuremath{\mathnormal{\mathbb{N}}}}
\newunicodechar{ℝ}{\ensuremath{\mathnormal{\mathbb{R}}}}
\newunicodechar{ℂ}{\ensuremath{\mathnormal{\mathbb{C}}}}
\newunicodechar{𝔹}{\ensuremath{\mathnormal{\mathbb{B}}}}
\newunicodechar{𝕍}{\ensuremath{\mathnormal{\mathbb{V}}}}
\newunicodechar{ℤ}{\ensuremath{\mathnormal{\mathbb{Z}}}}
\newunicodechar{ν}{\ensuremath{\mathnormal{\nu}}}
\newunicodechar{μ}{\ensuremath{\mathnormal{\mu}}}
\newunicodechar{◆}{\ensuremath{\mathnormal\blackdiamond}}
\newunicodechar{∸}{\ensuremath{\mathnormal\dotdiv}}
\newunicodechar{ᵇ}{\ensuremath{\mathnormal{^\AgdaFontStyle{b}}}}
\newunicodechar{⁻}{\ensuremath{\mathnormal{^-}}}
\newunicodechar{≥}{\ensuremath{\mathnormal{\geq}}}
\newunicodechar{ϕ}{\ensuremath{\mathnormal{\phi}}}
\newunicodechar{χ}{\ensuremath{\mathnormal{\chi}}}
\newunicodechar{∧}{\ensuremath{\mathnormal{\wedge}}}
\newunicodechar{∅}{\ensuremath{\mathnormal{\emptyset}}}
\newunicodechar{∣}{\ensuremath{\mathnormal{|}}}
\newunicodechar{⁇}{\ensuremath{\mathnormal{\mathrm{?\!?}}}}
\newunicodechar{∘}{\ensuremath{\mathnormal{\circ}}}
\newunicodechar{∀}{\ensuremath{\mathnormal{\forall}}}
\newunicodechar{ℓ}{\ensuremath{\mathnormal{\ell}}}
\newunicodechar{σ}{\ensuremath{\mathnormal{\sigma}}}
\newunicodechar{₁}{\ensuremath{\mathnormal{_1}}}
\newunicodechar{₂}{\ensuremath{\mathnormal{_2}}}
\newunicodechar{₃}{\ensuremath{\mathnormal{_3}}}
\newunicodechar{₄}{\ensuremath{\mathnormal{_4}}}
\newunicodechar{₅}{\ensuremath{\mathnormal{_5}}}
\newunicodechar{ₘ}{\ensuremath{\mathnormal{_\mathsf{m}}}}
\newunicodechar{ₛ}{\ensuremath{\mathnormal{_\mathsf{s}}}}
\newunicodechar{⊤}{\ensuremath{\mathnormal{\top}}}
\newunicodechar{⊥}{\ensuremath{\mathnormal{\bot}}}
\newunicodechar{≤}{\ensuremath{\mathnormal{\leq}}}
\newunicodechar{⍉}{\ensuremath{\mathnormal{∘\hspace{-0.455em}\backslash}}}
\newunicodechar{⦃}{\ensuremath{\mathnormal{\lbrace\!\lbrace}}}
\newunicodechar{⦄}{\ensuremath{\mathnormal{\rbrace\!\rbrace}}}
\newunicodechar{ᵢ}{\ensuremath{\mathnormal{_i}}}
\newunicodechar{ₗ}{\ensuremath{\mathnormal{_l}}}
\newunicodechar{ₒ}{\ensuremath{\mathnormal{_o}}}
\newunicodechar{ₚ}{\ensuremath{\mathnormal{_p}}}
\newunicodechar{ₙ}{\ensuremath{\mathnormal{_n}}}
\newunicodechar{ᵥ}{\ensuremath{\mathnormal{_v}}}
\newunicodechar{′}{\ensuremath{\mathnormal{\prime}}}
\newunicodechar{⊎}{\ensuremath{\mathnormal{\uplus}}}
\newunicodechar{≗}{\ensuremath{\mathnormal{\circeq}}}
\newunicodechar{⇒}{\ensuremath{\mathnormal{\Rightarrow}}}
\newunicodechar{ˢ}{\ensuremath{\mathnormal{^s}}}
\newunicodechar{ʸ}{\ensuremath{\mathnormal{^y}}}
\newunicodechar{⊔}{\ensuremath{\mathnormal{\sqcup}}}
\newunicodechar{⍨}{\ensuremath{\raisebox{-0.25ex}{\ddot\sim}}}
\newunicodechar{𝔣}{\ensuremath{\mathnormal{\mathfrak f}}}

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\IC\AgdaInductiveConstructor
\newcommand\OpF[1]{\AgdaOperator{\F{#1}}}

% \title{le me'oi .Agda.\ ke co'e ja velcki be tu'a la'o zoi.\ RISC-V\ .zoi.}
\author{la .varik.\ .VALefor.}

\begin{document}
\maketitle

\begin{abstract}
\noindent
% ni'o bau la .lojban.\ joi la'oi .Agda.\ la .varik.\ cu ciksi tu'a la'o zoi.\ RISC-V\ .zoi.\sds  .i na mulno pe'a
\end{abstract}

\section{le vrici}

\begin{code}
-- {-# OPTIONS --safe #-}
{-# OPTIONS --allow-unsolved-metas #-}

module Arvis.RV.Vrici where
open import Level
  using (
    _⊔_;
    Level
  )
  renaming (
    suc to lsuc;
    zero to 0ₗ
  )
open import Data.Fin
  as 𝔽
  using (
  )
  renaming (
    Fin to 𝔽
  )
open import Data.Nat
  as ℕ
  using (
    _<?_;
    _<_;
    ℕ
  )
open import Data.Sum
  as _⊎_
  using (
    inj₁;
    inj₂;
    _⊎_
  )
open import Data.Vec
  as 𝕍
  using (
    Vec
  )
open import Function
  using (
    typeOf;
    _on_;
    _∘₂_;
    _∋_;
    _ˢ_;
    _∘_;
    _$_
  )
  renaming (
    _|>_ to _▹_;
    flip to _⍨
  )
open import Data.Bool
  using (
    false;
    true
  )
  renaming (
    if_then_else_ to if
  )
open import Data.List
  as 𝕃
  using (
    List
  )
open import Data.Unit
  using (
    tt;
    ⊤
  )
open import Data.Empty
  as ⊥
  using (
    ⊥-elim
  )
open import Data.Product
  as Σ
  using (
    _×_;
    _,_
  )
open import Data.Integer
  as ℤ
  using (
    ℤ
  )
open import Data.Nat.DivMod
  as ℕ
  using (
    _mod_;
    _%_
  )
open import Relation.Nullary
  using (
    Dec;
    yes;
    ¬_;
    no
  )
open import Data.Fin.Properties
  as DFP
  using (
    toℕ-fromℕ<
  )
open import Data.Nat.Properties
  as ℕP
  using (
    m^n≡0⇒m≡0
  )
open import Data.Vec.Properties
  as 𝕍P
  using (
  )
open import Truthbrary.Record.Eq
  using (
    _≡ᵇ_;
    _≟_;
    Eq
  )
open import Relation.Nullary.Decidable
  using (
    isYes≗does;
    dec-false;
    dec-true;
    False;
    isYes
  )
open import Relation.Binary.PropositionalEquality
  as ≡
  using (
    cong;
    _≡_
  )

open import Arvis.Base
  using (
    Skami-S
  )
\end{code}

\section{le vrici je fancu}

\begin{code}
module 𝔽0 where
  main : {n : ℕ} → 𝔽 n → 𝔽 n
  main {0} ()
  main {ℕ.suc _} _ = 𝔽.zero

  module Veritas where
    d0 : {n : ℕ} → (x : 𝔽 n) → 0 ≡ 𝔽.toℕ (main x)
    d0 {0} ()
    d0 {ℕ.suc _} _ = ≡.refl

𝔽0 = 𝔽0.main
\end{code}

\begin{code}
≡⇒≡ᵇ : ∀ {a} → {A : Set a}
     → ⦃ _ : Eq A ⦄
     → {x z : A}
     → x ≡ z
     → x ≡ᵇ z ≡ true
≡⇒≡ᵇ {x = x} {z} = ≡.trans (isYes≗does _) ∘ dec-true (x ≟ z)
\end{code}

\begin{code}
¬≡⇒¬≡ᵇ : ∀ {a} → {A : Set a}
       → ⦃ _ : Eq A ⦄
       → {x z : A}
       → ¬_ $ x ≡ z
       → x ≡ᵇ z ≡ false
¬≡⇒¬≡ᵇ {x = x} {z} = ≡.trans (isYes≗does _) ∘ dec-false (x ≟ z)
\end{code}

\begin{code}
2^n≢0 : (n : ℕ) → False $ (2 ℕ.^ n) ≟ 0
2^n≢0 n with (2 ℕ.^ n) ≟ 0
... | no _ = tt
... | yes d = (λ ()) $ m^n≡0⇒m≡0 2 n d
\end{code}

\begin{code}
bitn : ℕ → ℕ → 𝔽 2
bitn n b = (_mod 2) $ ℕ._div_ n (2 ℕ.^ b) {2^n≢0 b}
\end{code}

\begin{code}
module log (b n : ℕ) where
  f : ℕ
  f = {!!}

  module Veritas where
    ml : n ℕ.≤_ $ b ℕ.^_ $ 1 ℕ.+ f
    ml = {!!}

    zm : n ℕ.≥_ $ b ℕ.^ f
    zm = {!!}

log = log.f
\end{code}

\begin{code}
module ℕ→ℤ (n : ℕ) where
  f : ℤ
  f = {!!}

  module Veritas where
    x+ : Set ∋ {!!}
       → f ≡ ℤ.pos n
    x+ = {!!}

    x- : Set ∋ {!!}
       → f ≡ ℤ.negsuc {!!}
    x- = {!!}

ℕ→ℤ = ℕ→ℤ.f
\end{code}

\begin{code}
mod∘toℕ : {m : ℕ} → {f : 𝔽 $ ℕ.suc m} → f ≡ 𝔽.toℕ f mod _
mod∘toℕ {m} {f} = ≡.sym $ begin
  𝔽.toℕ f mod _ ≡⟨ {!!} ⟩
  f ∎
  where
  open ≡.≡-Reasoning
\end{code}

\section{le rucyca'a se ctaipe}

\begin{code}
record Rucyca'a (b r : ℕ) : Set where
  field
    reg : Vec (𝔽 $ ℕ.suc b) r
    x0 : (ml : 0 ℕ.< r) → 𝔽.zero ≡ 𝕍.lookup reg (𝔽.fromℕ< ml)
\end{code}

\section{le skami se ctaipe}

\begin{code}
record Skami {a} (b r m : ℕ) (A : Set a) : Set (lsuc a) where
  inductive
  field
    pc : 𝔽 $ ℕ.suc b
    rucyca'a : Rucyca'a b r
    mem : Vec (𝔽 $ 2 ℕ.^ 8) m
    vrici : A
\end{code}

\section{le co'e ja midnoi se ctaipe}

\begin{code}
record Instruction {a} (A : Set a) (b r m : ℕ) : Set (lsuc a ⊔ lsuc 0ₗ) where
  field
    nibarda : ℕ
    f : Skami b r m A → Skami b r m A
\end{code}

\section{le co'e ja midnoi}

\begin{code}
module Instructions where
\end{code}

\begin{code}
  i-size : (b r m nibarda : ℕ) → ℕ
  i-size = {!!}
\end{code}

\begin{code}
  x0-vrici : {b r : ℕ}
           → (r₁ : 𝔽 r)
           → (n : 𝔽 $ ℕ.suc b)
           → (rc rc' : Vec (𝔽 $ ℕ.suc b) r)
           → (_≡_
               rc'
               (𝕍.updateAt
                 r₁
                 (λ _ → if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup rc r₁) n)
                 rc))
           → (ml : 0 ℕ.< r)
           → let 0d = λ R → 𝔽.zero ≡ 𝕍.lookup R (𝔽.fromℕ< ml) in
             0d rc
           → 0d rc'
  x0-vrici {b = b} r₁ n rx rx' d ml d0 = ≡.trans d0 $ ≡.sym rxdun
    where
    *r₁' = if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup rx r₁) n
    rxdun = begin
      f rx' ≡⟨ cong f d ⟩
      f (𝕍.updateAt r₁ (λ _ → *r₁') rx) ≡⟨ ud ⟩
      f rx ∎
      where
      f = λ x → 𝕍.lookup x $ 𝔽.fromℕ< ml
      open ≡.≡-Reasoning
      ud : f (𝕍.updateAt r₁ (λ _ → *r₁') rx) ≡ f rx
      ud with 𝔽.fromℕ< ml ≟ r₁
      ... | no N = 𝕍P.lookup∘updateAt′ _ _ N _
      ... | yes d = begin
        f (𝕍.updateAt r₁ (λ _ → *r₁') rx)
          ≡⟨ lud $ 𝕍.updateAt r₁ (λ _ → *r₁') rx ⟩
        𝕍.lookup (𝕍.updateAt r₁ (λ _ → *r₁') rx) r₁
          ≡⟨ 𝕍P.lookup∘updateAt r₁ rx ⟩
        *r₁'
          ≡⟨ ≡.refl ⟩
        if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup rx r₁) n
          ≡⟨ d ▹ ≡.sym ▹ cong (λ d → if (𝔽.toℕ d ≡ᵇ 0) _ _) ⟩
        if (𝔽.toℕ n0 ≡ᵇ 0) (𝕍.lookup rx n0) n
          ≡⟨ 𝔽P.toℕ-fromℕ< _ ▹ cong (λ d → if (d ≡ᵇ 0) (f rx) n) ⟩
        f rx ∎
        where
        n0 = 𝔽.fromℕ< ml
        lud : (x : Vec (𝔽 $ ℕ.suc b) _)
            → f x ≡ 𝕍.lookup x r₁
        lud x = d ▹ cong (𝕍.lookup x)
        import Data.Fin.Properties
          as 𝔽P
\end{code}

\begin{code}
  0-dro-s : {b r : ℕ}
          → (i : 𝔽 r)
          → (n : 𝔽 $ ℕ.suc b)
          → (rc rc' : Vec (𝔽 $ ℕ.suc b) r)
          → (_≡_
              rc'
              (𝕍.updateAt
                i
                (λ _ → if (𝔽.toℕ i ≡ᵇ 0) (𝕍.lookup rc i) n)
                rc))
          → 𝔽.toℕ i ≡ 0
          → rc ≡ rc'
  0-dro-s i n rc rc' d d0 = ≡.trans d ud ▹ ≡.sym
    where
    ud = updateAt-id rc _ _ $ ≡⇒≡ᵇ d0 ▹ cong (λ b → if b *i n)
      where
      *i = 𝕍.lookup rc i
      updateAt-id : ∀ {a} → {A : Set a}
                  → {n : ℕ}
                  → (x : Vec A n)
                  → (i : 𝔽 n)
                  → (f : A → A)
                  → f (𝕍.lookup x i) ≡ 𝕍.lookup x i
                  → 𝕍.updateAt i f x ≡ x
      updateAt-id (_ 𝕍.∷ _) 𝔽.zero _ = cong (𝕍._∷ _)
      updateAt-id (_ 𝕍.∷ _ 𝕍.∷ xs) (𝔽.suc i) f = cong (_ 𝕍.∷_) ∘ rd
        where
        rd = updateAt-id (_ 𝕍.∷ xs) i f
\end{code}

\begin{code}
  N0-d-s : {b r : ℕ}
         → (i : 𝔽 r)
         → (n : 𝔽 $ ℕ.suc b)
         → (rc rc' : Vec (𝔽 $ ℕ.suc b) r)
         → (_≡_
             rc'
             (𝕍.updateAt
               i
               (λ _ → if (𝔽.toℕ i ≡ᵇ 0) (𝕍.lookup rc i) n)
               rc))
         → ¬_ $ 𝔽.toℕ i ≡ 0
         → 𝕍.lookup rc' i ≡ n
  N0-d-s i n rc rc' d N = begin
    𝕍.lookup rc' i ≡⟨ d ▹ cong (λ x → 𝕍.lookup x i) ⟩
    𝕍.lookup (𝕍.updateAt i _ _) i ≡⟨ 𝕍P.lookup∘updateAt i rc ⟩
    if (𝔽.toℕ i ≡ᵇ 0) (𝕍.lookup rc i) n ≡⟨ ≡.refl ⟩
    _ ≡⟨ ¬≡⇒¬≡ᵇ N ▹ cong (λ b → if b (𝕍.lookup rc i) n) ⟩
    n ∎
    where
    open ≡.≡-Reasoning
\end{code}

\begin{code}
  N0-d-s' : {b r : ℕ}
          → (i : 𝔽 r)
          → (n : 𝔽 $ ℕ.suc b)
          → (rc rc' : Vec (𝔽 $ ℕ.suc b) r)
          → (_≡_
              rc'
              (𝕍.updateAt
                i
                (λ _ → if (𝔽.toℕ i ≡ᵇ 0) (𝕍.lookup rc i) n)
                rc))
          → (j : 𝔽 r)
          → ¬_ $ j ≡ i
          → 𝕍.lookup rc' j ≡ 𝕍.lookup rc j
  N0-d-s' i _ rc rc' d j N = begin
    𝕍.lookup rc' j ≡⟨ d ▹ cong (λ x → 𝕍.lookup x j) ⟩
    _ ≡⟨ 𝕍P.lookup∘updateAt′ j i N rc ⟩
    𝕍.lookup rc j ∎
    where
    open ≡.≡-Reasoning
\end{code}

\begin{code}
  Pc-Selidne : ∀ {a} → {A : Set a}
             → {b r m : ℕ}
             → ℕ
             → Skami b r m A
             → Skami b r m A
             → Set
  Pc-Selidne nibarda sk sk' = pc₂ ≡ (pc₁' + nibarda)
    where
    pc₂ = Skami.pc sk'
    pc₁' = 𝔽.toℕ $ Skami.pc sk
    _+_ : {n : ℕ} → ℕ → ℕ → 𝔽 $ ℕ.suc n
    _+_ {n} = (_mod ℕ.suc n) ∘₂ ℕ._+_
\end{code}

\begin{code}
  record RPc-S {a} {A : Set a}
               {b r m : ℕ}
               (is : List $ 𝔽 r)
               (x z : Skami b r m A) : Set a where
    private
      ra : Skami b r m A → Vec (𝔽 $ ℕ.suc b) r
      ra = Rucyca'a.reg ∘ Skami.rucyca'a

      D : ∀ {c} → {C : Set c} → (Skami b r m A → C) → Set c
      D f = f z ≡ f x

    field
      dr : (i : 𝔽 r)
         → ((j : 𝔽 _) → ¬_ $ i ≡ 𝕃.lookup is j)
         → D $ λ x → 𝕍.lookup (ra x) i
      dv : D Skami.vrici
      dm : D Skami.mem
\end{code}

\begin{code}
  record RPc-Sd {a} {A : Set a}
                {b r m : ℕ}
                (is : List $ 𝔽 r × 𝔽 (ℕ.suc b))
                (x z : Skami b r m A) : Set a where
    private
      ra : Skami b r m A → Vec (𝔽 $ ℕ.suc b) r
      ra = Rucyca'a.reg ∘ Skami.rucyca'a

    field
      rpcs : RPc-S (𝕃.map Σ.proj₁ is) x z
      dr' : (i : 𝔽 _)
          → (_≡_
              (Σ.proj₂ $ 𝕃.lookup is i)
              (𝕍.lookup
                (ra z)
                (Σ.proj₁ $ 𝕃.lookup is i)))

  0rpcs : ∀ {a} → {A : Set a}
        → {b r m : ℕ}
        → {r₁ : 𝔽 r}
        → {x z : Skami b r m A}
        → RPc-S 𝕃.[ 𝔽0 r₁ ] x z
        → RPc-S 𝕃.[] x z
  0rpcs {x = x} {z} R = record {
    dr = dr;
    dv = RPc-S.dv R;
    dm = RPc-S.dm R
    }
    where
    dr : (i : 𝔽 _)
       → (_ : (j : 𝔽 0)
            → ¬_ $ i ≡ 𝕃.lookup List.[] j)
       → ((λ f → f z ≡ f x)
           (λ x₁ →
              (𝕍.lookup
                (Rucyca'a.reg $ Skami.rucyca'a x₁)
                i)))
    dr 𝔽.zero f = ≡.trans {j = 𝔽.zero} {!!} {!!}
    dr (𝔽.suc i) f = RPc-S.dr R (𝔽.suc i) {!!}
\end{code}

\begin{code}
  record VMPc-S {a} {A : Set a}
                {b r m : ℕ}
                (is : List $ 𝔽 m)
                (x z : Skami b r m A) : Set a where
    private
      ma : Skami b r m A → Vec (𝔽 $ 2 ℕ.^ 8) m
      ma = Skami.mem

      D : ∀ {c} → {C : Set c} → (Skami b r m A → C) → Set c
      D f = f z ≡ f x

    field
      dm : (j : 𝔽 m)
         → ((i : 𝔽 _) → ¬_ $ j ≡ 𝕃.lookup is i)
         → D $ λ x → 𝕍.lookup (ma x) j
\end{code}

\begin{code}
  -- OP r₁, r₂, r₃
  module op1x3 (b r m nibarda : ℕ)
               (r₁ r₂ r₃ : 𝔽 r)
               (opf : (_⊎_
                        ((_ _ : 𝔽 $ ℕ.suc b) → 𝔽 $ ℕ.suc b)
                        (ℕ → ℕ → ℕ))) where
    module f {a} {A : Set a} (sk : Skami b r m A) where
      rx : Vec (𝔽 $ ℕ.suc b) r
      rx = Rucyca'a.reg $ Skami.rucyca'a sk

      *r₂ : 𝔽 $ ℕ.suc b
      *r₂ = 𝕍.lookup rx r₂

      *r₃ : 𝔽 $ ℕ.suc b
      *r₃ = 𝕍.lookup rx r₃

      pc+nb : 𝔽 $ ℕ.suc b
      pc+nb = (𝔽.toℕ (Skami.pc sk) ℕ.+ nibarda) mod _

      *r₁'! : 𝔽 $ ℕ.suc b
      *r₁'! = (_⊎_.[_,_]
                (λ f → f *r₂ *r₃)
                (λ f → (_mod _) $ f (𝔽.toℕ *r₂) $ 𝔽.toℕ *r₃)
                opf)

      *r₁' : 𝔽 $ ℕ.suc b
      *r₁' = if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup rx r₁) *r₁'!

      rx' : typeOf rx
      rx' = 𝕍.updateAt r₁ (λ _ → *r₁') rx

      x0 : (ml : 0 ℕ.< r) → 𝔽.zero ≡ 𝕍.lookup rx' (𝔽.fromℕ< ml)
      x0 ml = x0-vrici r₁ *r₁'! rx rx' ≡.refl ml x0'
        where
        x0' = Rucyca'a.x0 (Skami.rucyca'a sk) ml

      rc' : Rucyca'a b r
      rc' = record (Skami.rucyca'a sk) {reg = rx'; x0 = x0}

      f : Skami b r m A
      f = record sk {pc = pc+nb; rucyca'a = rc'}

    op : ∀ {a} → {A : Set a} → Instruction A b r m
    op = record {
      nibarda = nibarda;
      f = f.f
      }

    module Veritas-S {a} {A : Set a} (sk : Skami b r m A) where
      sk' : Skami b r m A
      sk' = Instruction.f op sk

      rpcs : RPc-S 𝕃.[ r₁ ] sk sk'
      rpcs = record {
        dr = λ j N → 𝕍P.lookup∘updateAt′ _ _ (N 𝔽.zero) _;
        dv = ≡.refl;
        dm = ≡.refl
        }

      rpcsd! : ¬_ $ 𝔽.toℕ r₁ ≡ 0
             → RPc-Sd 𝕃.[ r₁ , f.*r₁'! sk ] sk sk'
      rpcsd! N = record {
        rpcs = rpcs;
        dr' = λ {𝔽.zero → ≡.sym $ begin
            𝕍.lookup rx' r₁ ≡⟨ 𝕍P.lookup∘updateAt r₁ _ ⟩
            *r₁' ≡⟨ ¬≡⇒¬≡ᵇ N ▹ cong (λ b → if b (𝕍.lookup rx r₁) *r₁'!) ⟩
            *r₁'! ∎
          }
        }
        where
        open f sk
        open ≡.≡-Reasoning

      0-dro : 𝔽.toℕ r₁ ≡ 0
            →((_≡_ on_ $ Rucyca'a.reg ∘ Skami.rucyca'a)
               sk
               sk')
      0-dro = 0-dro-s r₁ *r₁'! (rvra sk) _ ≡.refl
        where
        rvra = Rucyca'a.reg ∘ Skami.rucyca'a
        open f sk

      rpcsd0 : 𝔽.toℕ r₁ ≡ 0 → RPc-Sd 𝕃.[] sk sk'
      rpcsd0 d = record {
        dr' = λ ();
        rpcs = record {
          dr = dr;
          dv = ≡.refl;
          dm = ≡.refl
          }
        }
        where
        dr : (j : 𝔽 r)
           → ((i : 𝔽 0) → ¬_ $ j ≡ 𝕃.lookup 𝕃.[] i)
           → ((λ f → f sk' ≡ f sk)
               (λ x →
                  (𝕍.lookup
                    (Rucyca'a.reg $ Skami.rucyca'a x)
                    j)))
        dr 𝔽.zero = {!!}
        dr (𝔽.suc f) = {!!}

      pc-s : Pc-Selidne nibarda sk sk'
      pc-s = ≡.refl
\end{code}

\begin{code}
  -- | op r₁, r₂ , imm
  module op1x1i (b r mx nibarda : ℕ)
                (r₁ r₂ : 𝔽 r)
                (imm : 𝔽 $ i-size b r mx nibarda)
                (opf : ℕ → ℕ → ℕ) where
    module f {a} {A : Set a}
             (sk : Skami b r mx A) where

      pc+nb : 𝔽 $ ℕ.suc b
      pc+nb = (𝔽.toℕ (Skami.pc sk) ℕ.+ nibarda) mod _

      reg : Vec (𝔽 $ ℕ.suc b) r
      reg = Rucyca'a.reg $ Skami.rucyca'a sk

      *r₂ : 𝔽 $ ℕ.suc b
      *r₂ = 𝕍.lookup reg r₂

      *r₁'! : 𝔽 $ ℕ.suc b
      *r₁'! = opf (𝔽.toℕ imm) (𝔽.toℕ *r₂) mod _

      *r₁' : 𝔽 $ ℕ.suc b
      *r₁' = if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup reg r₁) *r₁'!

      reg' : Vec (𝔽 $ ℕ.suc b) r
      reg' = 𝕍.updateAt r₁ (λ _ → *r₁') reg

      rx : Rucyca'a b r
      rx = record (Skami.rucyca'a sk) {reg = reg'; x0 = x0}
        where
        x0 = x0-vrici r₁ _ reg _ ≡.refl ˢ x0'
          where
          x0' = Rucyca'a.x0 $ Skami.rucyca'a sk

      f : Skami b r mx A
      f = record sk {rucyca'a = rx; pc = pc+nb}

    op : ∀ {a} → {A : Set a} → Instruction A b r mx
    op = record {
      nibarda = nibarda;
      f = f.f
      }
\end{code}

\begin{code}
  -- | op r₁, r₂, imm
  module op1x1i+ {a}
                 (A : Set a)
                 (b r mx nibarda : ℕ)
                 (r₁ r₂ : 𝔽 r)
                 (imm : 𝔽 $ i-size b r mx nibarda)
                 (opf : ℕ
                      → ℕ
                      → ℕ
                      → ℕ
                      → A
                      → Rucyca'a b r
                      → Vec (𝔽 $ 2 ℕ.^ 8) mx
                      → Skami b r mx A) where
    module f (sk : Skami b r mx A) where

      pc+nb : 𝔽 $ ℕ.suc b
      pc+nb = (𝔽.toℕ (Skami.pc sk) ℕ.+ nibarda) mod _

      reg : Vec (𝔽 $ ℕ.suc b) r
      reg = Rucyca'a.reg $ Skami.rucyca'a sk

      *r₁ : 𝔽 $ ℕ.suc b
      *r₁ = 𝕍.lookup reg r₁

      *r₂ : 𝔽 $ ℕ.suc b
      *r₂ = 𝕍.lookup reg r₂

      f : Skami b r mx A
      f = (record
            (opf
              (𝔽.toℕ imm)
              (𝔽.toℕ *r₁)
              (𝔽.toℕ *r₂)
              (𝔽.toℕ $ Skami.pc sk)
              (Skami.vrici sk)
              (Skami.rucyca'a sk)
              (Skami.mem sk))
            {pc = pc+nb})

    op : Instruction A b r mx
    op = record {
      nibarda = nibarda;
      f = f.f
      }
\end{code}
\end{document}
