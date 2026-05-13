(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange red
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright orange)
    (is-upright red)
    (not (inserted brown))
    (inserted orange)
    (inserted red)

    (depends-on brown red)
    (depends-on brown red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted red)
    )
  )
)
