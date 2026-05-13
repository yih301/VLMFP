(define (problem assembly)
  (:domain assembly)

  (:objects
    orange red yellow
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (is-upright red)
    (is-upright yellow)
    (not (inserted orange))
    (inserted red)
    (inserted yellow)

    (depends-on orange red)
    (depends-on orange red)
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
