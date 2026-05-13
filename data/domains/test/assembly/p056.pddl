(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green pink purple
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (not (is-upright green))
    (not (is-upright pink))
    (is-upright purple)
    (inserted gray)
    (not (inserted green))
    (not (inserted pink))
    (not (inserted purple))

    (depends-on gray green)
    (depends-on gray green)
    (depends-on pink purple)
    (depends-on pink purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
    )
  )
)
