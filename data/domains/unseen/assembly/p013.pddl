(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright orange)
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (inserted brown)
    (not (inserted orange))
    (inserted red)
    (inserted yellow)

    (depends-on red blue)
    (depends-on red blue)
    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on orange yellow)
    (depends-on orange yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
