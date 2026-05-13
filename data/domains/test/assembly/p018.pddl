(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright red))
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted brown))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on red brown)
    (depends-on red brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted red)
      (inserted yellow)
    )
  )
)
