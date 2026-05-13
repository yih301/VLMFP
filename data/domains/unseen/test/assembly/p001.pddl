(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green orange purple red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (not (is-upright green))
    (not (is-upright orange))
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (not (inserted brown))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on brown green)
    (depends-on brown green)
    (depends-on orange green)
    (depends-on orange green)
    (depends-on red green)
    (depends-on red green)
    (depends-on purple green)
    (depends-on purple green)
    (depends-on yellow green)
    (depends-on yellow green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
