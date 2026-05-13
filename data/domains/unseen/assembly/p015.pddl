(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright purple)
    (inserted blue)
    (not (inserted brown))
    (inserted purple)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on brown blue)
    (depends-on brown blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted purple)
    )
  )
)
