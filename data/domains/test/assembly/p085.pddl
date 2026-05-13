(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright green)
    (is-upright pink)
    (is-upright red)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted pink))
    (inserted red)
    (not (inserted yellow))

    (depends-on green red)
    (depends-on green red)
    (depends-on pink red)
    (depends-on pink red)
    (depends-on yellow red)
    (depends-on yellow red)
    (depends-on blue green)
    (depends-on blue green)
    (depends-on gray pink)
    (depends-on gray pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
