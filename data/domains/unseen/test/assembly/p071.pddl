(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright yellow)
    (inserted gray)
    (inserted green)
    (not (inserted orange))
    (inserted yellow)

    (depends-on gray green)
    (depends-on gray green)
    (depends-on orange green)
    (depends-on orange green)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted yellow)
    )
  )
)
