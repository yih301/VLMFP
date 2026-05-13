(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright purple)
    (is-upright red)
    (not (is-upright yellow))
    (inserted gray)
    (not (inserted green))
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on gray yellow)
    (depends-on gray yellow)
    (depends-on purple green)
    (depends-on purple green)
    (depends-on red yellow)
    (depends-on red yellow)
    (depends-on yellow green)
    (depends-on yellow green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
