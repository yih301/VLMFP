(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange pink purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright orange))
    (is-upright pink)
    (is-upright purple)
    (inserted blue)
    (not (inserted orange))
    (inserted pink)
    (inserted purple)

    (depends-on blue purple)
    (depends-on blue purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted pink)
      (inserted purple)
    )
  )
)
