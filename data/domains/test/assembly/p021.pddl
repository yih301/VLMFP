(define (problem assembly)
  (:domain assembly)

  (:objects
    orange red yellow
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (not (is-upright red))
    (is-upright yellow)
    (inserted orange)
    (not (inserted red))
    (not (inserted yellow))

    (depends-on yellow orange)
    (depends-on yellow orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
