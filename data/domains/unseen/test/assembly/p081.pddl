(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright purple)
    (not (is-upright red))
    (inserted blue)
    (inserted brown)
    (inserted purple)
    (not (inserted red))

    (depends-on purple red)
    (depends-on purple red)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted purple)
      (inserted red)
    )
  )
)
