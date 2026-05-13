(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright orange)
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted orange))
    (inserted red)
    (not (inserted yellow))

    (depends-on blue red)
    (depends-on blue red)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on yellow red)
    (depends-on yellow red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
