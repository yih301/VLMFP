(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray orange
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (not (inserted blue))
    (inserted brown)
    (inserted gray)
    (inserted orange)

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on orange blue)
    (depends-on orange blue)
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
