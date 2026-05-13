(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (not (is-upright purple))
    (is-upright red)
    (is-upright yellow)
    (inserted green)
    (inserted orange)
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on yellow red)
    (depends-on yellow red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
