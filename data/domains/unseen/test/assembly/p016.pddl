(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (inserted green)
    (inserted orange)
    (inserted pink)
    (inserted purple)
    (not (inserted yellow))

    (depends-on green pink)
    (depends-on green pink)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on yellow pink)
    (depends-on yellow pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
