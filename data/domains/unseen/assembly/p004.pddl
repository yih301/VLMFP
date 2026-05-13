(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange pink
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (inserted blue)
    (inserted green)
    (not (inserted orange))
    (inserted pink)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on orange green)
    (depends-on orange green)
    (depends-on pink green)
    (depends-on pink green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted pink)
    )
  )
)
