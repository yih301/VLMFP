(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange red
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright orange)
    (is-upright red)
    (not (inserted gray))
    (inserted orange)
    (inserted red)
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
