(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright yellow))
    (not (inserted blue))
    (inserted brown)
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted yellow))

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on yellow pink)
    (depends-on yellow pink)
    (depends-on brown pink)
    (depends-on brown pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
