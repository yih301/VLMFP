(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright green))
    (is-upright red)
    (inserted blue)
    (not (inserted green))
    (not (inserted red))

    (depends-on blue green)
    (depends-on blue green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted red)
    )
  )
)
