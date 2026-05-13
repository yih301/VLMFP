(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright green))
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (inserted gray)
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on green gray)
    (depends-on green gray)
    (depends-on pink red)
    (depends-on pink red)
    (depends-on purple gray)
    (depends-on purple gray)
    (depends-on red purple)
    (depends-on red purple)
    (depends-on yellow pink)
    (depends-on yellow pink)
    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on orange red)
    (depends-on orange red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
