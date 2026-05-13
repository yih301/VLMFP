(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (inserted green)
    (not (inserted orange))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
    )
  )
)
