(define (problem assembly)
  (:domain assembly)

  (:objects
    blue pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (inserted blue)
    (inserted pink)
    (inserted purple)
    (not (inserted yellow))

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on yellow purple)
    (depends-on yellow purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
