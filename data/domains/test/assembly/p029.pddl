(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright yellow)
    (not (inserted blue))
    (not (inserted green))
    (inserted orange)
    (not (inserted pink))
    (inserted yellow)

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on green orange)
    (depends-on green orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on yellow orange)
    (depends-on yellow orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
