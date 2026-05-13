(define (problem assembly)
  (:domain assembly)

  (:objects
    brown yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright yellow)
    (not (inserted brown))
    (inserted yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted yellow)
    )
  )
)
