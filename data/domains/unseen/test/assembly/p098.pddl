(define (problem assembly)
  (:domain assembly)

  (:objects
    orange purple
  )

  (:init
    (arm-empty)

    (not (is-upright orange))
    (is-upright purple)
    (not (inserted orange))
    (inserted purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted purple)
    )
  )
)
