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
    (not (is-upright red))
    (inserted blue)
    (inserted brown)
    (inserted orange)
    (not (inserted red))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on orange brown)
    (depends-on orange brown)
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
