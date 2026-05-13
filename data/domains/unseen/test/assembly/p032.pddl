(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange purple red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (is-upright orange)
    (is-upright purple)
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted purple))
    (inserted red)
    (not (inserted yellow))

    (depends-on blue green)
    (depends-on blue green)
    (depends-on green orange)
    (depends-on green orange)
    (depends-on purple green)
    (depends-on purple green)
    (depends-on red green)
    (depends-on red green)
    (depends-on yellow orange)
    (depends-on yellow orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
