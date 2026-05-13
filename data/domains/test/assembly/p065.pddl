(define (problem assembly)
  (:domain assembly)

  (:objects
    green yellow
  )

  (:init
    (arm-empty)

    (not (is-upright green))
    (is-upright yellow)
    (not (inserted green))
    (inserted yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted yellow)
    )
  )
)
