(define (problem assembly)
  (:domain assembly)

  (:objects
    orange red
  )

  (:init
    (arm-empty)

    (is-upright orange)
    (not (is-upright red))
    (inserted orange)
    (not (inserted red))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted red)
    )
  )
)
