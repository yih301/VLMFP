(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange pink yellow
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright yellow)
    (not (inserted green))
    (inserted orange)
    (inserted pink)
    (inserted yellow)

    (depends-on pink green)
    (depends-on pink green)
    (depends-on yellow pink)
    (depends-on yellow pink)
    (depends-on orange yellow)
    (depends-on orange yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
