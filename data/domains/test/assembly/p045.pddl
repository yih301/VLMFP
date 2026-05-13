(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright gray))
    (is-upright green)
    (is-upright pink)
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted pink))

    (depends-on green blue)
    (depends-on green blue)
    (depends-on pink blue)
    (depends-on pink blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted pink)
    )
  )
)
