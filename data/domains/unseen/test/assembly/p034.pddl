(define (problem assembly)
  (:domain assembly)

  (:objects
    gray orange yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright orange)
    (is-upright yellow)
    (inserted gray)
    (not (inserted orange))
    (inserted yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted orange)
      (inserted yellow)
    )
  )
)
