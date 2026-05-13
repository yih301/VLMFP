(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright orange)
    (is-upright red)
    (inserted gray)
    (inserted orange)
    (not (inserted red))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted red)
    )
  )
)
