(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright gray))
    (not (is-upright green))
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on pink gray)
    (depends-on pink gray)
    (depends-on purple pink)
    (depends-on purple pink)
    (depends-on yellow pink)
    (depends-on yellow pink)
    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on green gray)
    (depends-on green gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
