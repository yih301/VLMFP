(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright green))
    (is-upright pink)
    (not (is-upright purple))
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on pink gray)
    (depends-on pink gray)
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
