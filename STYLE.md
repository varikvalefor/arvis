# lo tadji be tu'a lo velcki

## tu'a lo mapti se ctaipe
ni'o la .varik. cu jinvi le du'u lo na'e cmavlaka'i se ctaipe cu zmadu lo cmavlaka'i se ctaipe le ka ce'u jai filri'a lo nu facki tu'a lo cfila kei kei joi le ka ce'u mapti

.i mupli fa zoi zoi.

    *r₁'≤*r₂ : (𝔽._≤_
                 (𝕍.lookup (Rucyca'a.reg $ Skami.rucyca'a $ Instruction.f bclr sk) r₁)
                 (𝕍.lookup (Rucyca'a.reg $ Skami.rucyca'a sk) r₂))

.zoi. noi ke'a zmadu zoi zoi.

    *r₁'≤*r₂ : (𝔽._≤_
                 (𝕍.lookup rx r₁)
                 (𝕍.lookup rx' r₂))

.zoi. le ka ce'u barda... je ku'i ko'a xi no goi le ka la .varik. cu jinvi le du'u co'e ja nandu fa lo nu jmisre fi ce'u ge'u noi la .varik. cu jinvi le du'u ke'a jai vajni

.i ji'a la .varik. cu jinvi le du'u frili cumki fa lo nu ciksi lo ctaipe fo lo cmavlaka'i co'e

## tu'a lo fancu me'oi .module.
ni'o la .varik. cu jinvi le du'u lo me'oi .module. cu jai filri'a lo nu ciksi lo pluja je fancu... ku je cu ciski lo ctaipe be lo su'u ri mapti

.i la .varik. cu jinvi le du'u su'o da poi ke'a pluja je fancu zo'u mapti fa lo nu ciksi da fo lo me'oi .module. poi ke'a selcme lo cmene be da je cu se pagbu lo velcki be da be'o noi ke'a xi re selcme la'oi .main. ku'o je poi ke'a se pagbu lo co'e ja fancu je jai sarcu be tu'a da  .i la .varik. cu jinvi le du'u mapti fa lo nu lo panra be zoi zoi. fancu = fancu.main .zoi. cu se lidne lo velcki be lo me'oi .module.

.i mupli fa zoi zoi.

    module crap where
      f : ℕ → ℕ
      f = {!!}

      main : ℕ → ℕ
      main = f ∘ {!!}

      module Veritas where
        d0 : main 0 ≡ 0
        d0 = {!!}

    crap = crap.main
    
.zoi.
