(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (is-upright orange)
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted green))
    (inserted orange)
    (inserted red)
    (not (inserted yellow))

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on green red)
    (depends-on green red)
    (depends-on orange yellow)
    (depends-on orange yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
