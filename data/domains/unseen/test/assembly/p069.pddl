(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted blue))
    (inserted green)
    (inserted pink)
    (inserted purple)
    (inserted yellow)

    (depends-on green purple)
    (depends-on green purple)
    (depends-on blue pink)
    (depends-on blue pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
