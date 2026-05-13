(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green orange yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (is-upright orange)
    (is-upright yellow)
    (not (inserted brown))
    (inserted green)
    (inserted orange)
    (not (inserted yellow))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted orange)
      (inserted yellow)
    )
  )
)
