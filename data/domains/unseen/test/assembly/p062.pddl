(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright gray)
    (is-upright green)
    (not (is-upright pink))
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted green))
    (not (inserted pink))
    (not (inserted yellow))

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on gray yellow)
    (depends-on gray yellow)
    (depends-on green brown)
    (depends-on green brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted yellow)
    )
  )
)
