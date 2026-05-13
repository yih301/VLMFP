(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright orange)
    (not (is-upright yellow))
    (inserted blue)
    (inserted orange)
    (not (inserted yellow))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted yellow)
    )
  )
)
