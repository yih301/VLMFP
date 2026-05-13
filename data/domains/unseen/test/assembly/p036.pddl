(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (not (inserted brown))
    (inserted gray)
    (inserted orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
    )
  )
)
