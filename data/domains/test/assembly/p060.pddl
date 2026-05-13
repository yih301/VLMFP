(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright orange)
    (is-upright red)
    (not (inserted blue))
    (inserted brown)
    (not (inserted orange))
    (inserted red)

    (depends-on orange brown)
    (depends-on orange brown)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted red)
    )
  )
)
