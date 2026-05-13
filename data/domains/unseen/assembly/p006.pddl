(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (not (inserted blue))
    (inserted green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
    )
  )
)
