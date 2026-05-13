(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (inserted gray)
    (inserted green)
    (inserted pink)
    (inserted purple)
    (inserted red)
    (not (inserted yellow))

    (depends-on gray purple)
    (depends-on gray purple)
    (depends-on green gray)
    (depends-on green gray)
    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on red pink)
    (depends-on red pink)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
