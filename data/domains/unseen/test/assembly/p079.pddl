(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green orange
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (is-upright orange)
    (inserted brown)
    (not (inserted green))
    (inserted orange)

    (depends-on green brown)
    (depends-on green brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted orange)
    )
  )
)
