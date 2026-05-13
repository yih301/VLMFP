(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (not (is-upright red))
    (is-upright yellow)
    (inserted gray)
    (inserted green)
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted red))
    (inserted yellow)

    (depends-on green gray)
    (depends-on green gray)
    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on red gray)
    (depends-on red gray)
    (depends-on yellow green)
    (depends-on yellow green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
