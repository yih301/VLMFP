(define (problem assembly)
  (:domain assembly)

  (:objects
    green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted green))
    (inserted pink)
    (inserted purple)
    (not (inserted yellow))

    (depends-on purple green)
    (depends-on purple green)
    (depends-on yellow pink)
    (depends-on yellow pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
