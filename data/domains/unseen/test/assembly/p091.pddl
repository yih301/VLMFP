(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green pink yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (not (is-upright green))
    (is-upright pink)
    (is-upright yellow)
    (inserted brown)
    (inserted gray)
    (not (inserted green))
    (inserted pink)
    (inserted yellow)

    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on green yellow)
    (depends-on green yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted yellow)
    )
  )
)
