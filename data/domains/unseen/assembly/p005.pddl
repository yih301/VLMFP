(define (problem assembly)
  (:domain assembly)

  (:objects
    green red yellow
  )

  (:init
    (arm-empty)

    (is-upright green)
    (not (is-upright red))
    (is-upright yellow)
    (inserted green)
    (not (inserted red))
    (inserted yellow)

    (depends-on yellow green)
    (depends-on yellow green)
    (depends-on red yellow)
    (depends-on red yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted red)
      (inserted yellow)
    )
  )
)
