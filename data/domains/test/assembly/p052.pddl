(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright orange))
    (inserted blue)
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted orange))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on orange gray)
    (depends-on orange gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted orange)
    )
  )
)
