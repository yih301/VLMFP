(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright orange)
    (not (inserted blue))
    (inserted brown)
    (inserted orange)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on orange blue)
    (depends-on orange blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
    )
  )
)
