(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange pink purple red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright green))
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted green))
    (not (inserted orange))
    (inserted pink)
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on green red)
    (depends-on green red)
    (depends-on orange red)
    (depends-on orange red)
    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on purple red)
    (depends-on purple red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
