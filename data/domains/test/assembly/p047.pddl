(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange purple red
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (is-upright purple)
    (is-upright red)
    (inserted green)
    (inserted orange)
    (not (inserted purple))
    (inserted red)

    (depends-on orange purple)
    (depends-on orange purple)
    (depends-on red orange)
    (depends-on red orange)
    (depends-on green purple)
    (depends-on green purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted red)
    )
  )
)
