(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright orange)
    (not (is-upright red))
    (inserted blue)
    (inserted green)
    (inserted orange)
    (not (inserted red))

    (depends-on red green)
    (depends-on red green)
    (depends-on blue orange)
    (depends-on blue orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted red)
    )
  )
)
