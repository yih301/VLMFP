(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright orange)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted brown))
    (not (inserted orange))
    (not (inserted yellow))

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on blue brown)
    (depends-on blue brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted yellow)
    )
  )
)
